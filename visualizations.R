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
