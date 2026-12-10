# visualizations.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# All flashy and fun visualizations are found here
# Visualizations that are meant for code usage for values are found in
# their respective files. 
# This contains functions that get called by other code files to create
# visualizations. As such, these visualizations may be very specific in their
# requirements.

theme_538 <- function(...) {ggthemes::theme_fivethirtyeight(...) +
    theme(axis.title = element_text())
}

my_palette <- c("#0072B2", "#D55E00", "#009E73", "#CC79A7", "#E69F00",
                "#56B4E9", "#F0E442")   

# Let's make a variable importance plot that looks nice.
varImpBar <- function(varImpDF, n = 12, title = NULL, theme = theme_minimal()) 
  {
  varImpDF$Variable <- rownames(varImpDF)
  varImpDF$Importance <- varImpDF[[1L]]
  varImpDF <- head(varImpDF[order(varImpDF$Importance, decreasing = TRUE),], n)
  
  ggplot(varImpDF, aes(x = Importance, y = reorder(Variable, Importance))) +
    geom_col() +
    labs(title = title, x = "Importance", y = "Variable Name") +
    theme
}

# Create descripotive plots that use the response variable: 
# AISelect and the predictor variables in the final GLM models.
# This function is just a wrapper around the ggplot visualization
# tool for different plots.

# Predictive Plots with Intervals
plot_ai_prob <- function(model, var, label, level_order = NULL) {
  pred <- as.data.frame(predict_response(model, terms = var))
  
  # Use a custom order if one is given, otherwise keep the model's order
  if (is.null(level_order)) level_order <- unique(as.character(pred$x))
  pred$x <- factor(pred$x, levels = rev(level_order))
  
  ggplot(pred, aes(x = predicted, y = x)) +
    geom_pointrange(aes(xmin = conf.low, xmax = conf.high)) +
    scale_x_continuous(labels = scales::percent) +
    labs(title = paste("Predicted Probability of Using AI by", label),
         x = "Predicted Probability",
         y = label) +
    theme_minimal()
}

plot_ai_bar <- function(model, var, label, theme = theme_minimal()) {
  pred <- as.data.frame(predict_response(model, terms = var))
  
  ggplot(pred, aes(x = predicted, y = reorder(x, predicted))) +
    geom_col(fill = "steelblue") +
    scale_x_continuous(labels = scales::percent) +
    labs(title = paste("Predicted Probability of AI Use by", label),
         x = "Predicted Probability", y = NULL) +
    theme
}

# How about a box plot
plot_ai_box <- function(dataset, xVar, yVar, fillColor = "steelblue", 
                    theme = theme_minimal()) 
  {
  ggplot(data = dataset, aes(x = xVar, y = yVar)) +
    geom_boxplot(fill = fillColor) +
    coord_flip() +
    theme
}

# What about a Lollipop Chart?
plot_ai_lollipop <- function(model, var, label, theme = theme_minimal()) {
  pred <- as.data.frame(predict_response(model, terms = var))
  
  ggplot(pred, aes(x = predicted, y = reorder(x, predicted))) +
    geom_segment(aes(x = 0, xend = predicted, yend = reorder(x, predicted))) +
    geom_point(size = 4, color = "steelblue") +
    geom_text(aes(label = scales::percent(predicted, accuracy = 1)), 
              hjust = -0.5) +
    scale_x_continuous(labels = scales::percent, expand = expansion(mult = 0.1)
                       ) +
    labs(title = paste("Predicted Probability of AI Use by", label),
         x = "Predicted Probability", y = NULL) +
    theme
}

# Dot Plots anyone?
plot_ai_dot <- function(model, var, label, theme = theme_minimal()) {
  pred <- as.data.frame(predict_response(model, terms = var))
  
  ggplot(pred, aes(x = predicted, y = reorder(x, predicted))) +
    geom_pointrange(aes(xmin = conf.low, xmax = conf.high), 
                    color = "steelblue") +
    geom_text(aes(x = conf.low, label = scales::percent(conf.low, accuracy = 1)
                  ), hjust = 1.2) +
    geom_text(aes(x = conf.high, label = scales::percent(
      conf.high, accuracy = 1)), hjust = -0.2) +
    scale_x_continuous(labels = scales::percent, expand = expansion(mult = 0.1)
                       ) +
    labs(title = paste("Predicted Probability of AI Use by", label),
         x = "Predicted Probability", y = NULL) +
    theme
}

oddsRatioPlot <- function(model, variable, title = NULL, 
                          theme = theme_minimal()) {
  broom::tidy(model, conf.int = TRUE, exponentiate = TRUE) |>
    filter(startsWith(term, variable)) |>
    mutate(term = substring(term, nchar(variable) + 1)) |>
    ggplot(aes(x = estimate, y = term)) +
    geom_pointrange(aes(xmin = conf.low, xmax = conf.high)) +
    geom_vline(xintercept = 1, linetype = "dashed") +
    labs(title = title, x = "Odds Ratio (95% CI)", y = NULL) +
    theme
}

proportionPlot <- function(df, variable, title = NULL, xLab = NULL,
                           theme = theme_minimal()) {
  df |>
    group_by({{ variable }}) |>
    summarize(Proportion = mean(AISelect == "Yes"), count = n()) |>
    ggplot(aes(x = {{ variable }}, y = Proportion)) +
    geom_point(aes(size = count), color = "steelblue", alpha = 0.7) +
    scale_y_continuous(labels = scales::label_percent()) +
    labs(title = title, x = xLab, y = "Percentage Using AI",
         size = "Respondents") +
    theme
}

# Our wonderful Coding Experience Chart. Codex was used to help make this
plot_coding_experience <- function(model, years = 0:40, title = title,
                                   theme = theme_minimal()) {
  respondents <- model.frame(model)
  
  predicted <- sapply(years, function(year) {
    mean(predict(model, transform(respondents, YearsCode = year),
                 type = "response"))
  })
  
  ggplot(data.frame(years, predicted), aes(years, predicted)) +
    geom_line(color = "steelblue", linewidth = 1) +
    scale_y_continuous(labels = scales::label_percent()) +
    labs(title = title,
         x = "Years of coding experience",
         y = "Predicted probability of AI use at work") +
    theme
}


# Plot the combined ROC curves and compare them with their AUC values
# This visualization requires 5 models to be used. 
plot_combined_roc <- function(roc_data, title, theme = theme_minimal(),
                              color_scale = scale_color_manual(
                                values = my_palette
                              )) 
{
  ggplot() +
    geom_abline(slope = 1, intercept = 0,linetype = "dashed", 
                color = "gray60") +
    geom_line(aes(x = 1 - Specificity, y = Sensitivity, color = Model),
              data = roc_data) +
    geom_text(data = roc_data |> distinct(Model, AUC) |> arrange(desc(AUC)),
              aes(x = 0.75, y = c(0.5, 0.45, 0.4, 0.35, 0.3), color = Model,
                  label = paste0(Model, " AUC = ", sprintf("%.3f", AUC)))) +
     color_scale +
      labs(x = "1 - Specificity", y = "Sensitivity", title = title) +
      theme +
      theme(legend.position = "none")
}




