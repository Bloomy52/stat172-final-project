# forest.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This is the R Code for the Random Forest

# NOTE:
# Before creating the random forest, check to see how many cores you have
# available on your device. In general, you should take the number of cores
# you have on your device and then divide that by two to get the number of
# threads that you can use in ranger. 
# For Example: my device has 15 cores, so I used 8 threads.
parallel::detectCores(logical = TRUE)


# Create a random forest
myforest <- ranger(AISelect ~ . ,
                   data = train.df, #TRAINING DATA
                   num.trees = 500, #fit B=500 classification trees 
                   mtry = 28,
                   importance = "permutation", #can help us identify important
                   # predictors
                   probability = TRUE, # gives us probability forest
                   num.threads = 8 
)
# originally, the randomForests package was VERY SLOW, so I switched to
# ranger to make it faster. You can find the testing script and its 
# instructions/documentation in `tests/rf_time_test.R`
# When selecting the number of threads

# print the forest
myforest

rf_model <- rand_forest(mtry=tune(),
                        trees = 500) |> 
  set_mode("classification") |>
  set_engine("ranger", num.threads = 12)

rf_rec <- recipe(AISelect ~ ., data = train.df)

rf_wf <- workflow() |> 
  add_model(rf_model) |> 
  add_recipe(rf_rec)

set.seed(1677859459)
folds <- vfold_cv(train.df, v = 5)

rf_tuned <- tune_grid(
  rf_wf, #workflow from step 3
  resamples = folds, #our cross validation folds
  grid = tibble(mtry = c(28, 14, 56, 7, 4)), # start with 28
  metrics = metric_set(roc_auc)  
)

rf_results <- rf_tuned |> collect_metrics()

View(rf_results)

best_params <- select_best(rf_tuned, metric = "roc_auc")
best_params
# for me, the best result was mtry = 28 at an AUC of 0.8058564 
# Though, mtry = 14 was a very close second at 0.8053788.
# Since this was in a margin of error, I added in 7. 7 then became the
# best mtry with an AUC value of 0.8064070. So I added in 4.
# 7 still had the highest AUC value at 0.8064070.

# Create the final forest
final_forest <- ranger(AISelect ~ .,
                       data = train.df,
                       num.trees = 500,
                       mtry = best_params |> pull(mtry),
                       importance = "permutation",
                       probability = TRUE,
                       num.threads = 8)

final_forest

# Create the ROC Curve and AUC pi
# ROC curve
# assuming positive event is "Yes"
pi_hat_rf <- predict(final_forest, data = test.df)$predictions[, "Yes"]
#pi_hat consists of all probability of Yes for the test data frame
rocCurveForest <- roc(response = test.df$AISelect, #first give it the truth
                predictor = pi_hat_rf, #give it predicted probs of POS. EVENT
                levels = c("No", "Yes"))

plot(rocCurveForest, print.thres=TRUE, print.auc=TRUE,
     main = "ROC Curve of Random Forest Model")
# So if we set pi* to be 0.817, we can achieve a specificity of 0.753,
# and a sensitivity of 0.724. 
# That is, we will predict a user to not use AI 75.3% of the time when they
# do not use AI. Also, we will predict a user to use AI 72.4% of the time
# when they actually use AI.
# The area under the curve is 0.805.

# make data frame of Random Tree
forest_data <- data.frame(
  Model = "Random Forest",
  Specificity = rocCurveForest$specificities,
  Sensitivity = rocCurveForest$sensitivities,
  AUC = as.numeric(rocCurveForest$auc)
)

# The cutoff value is the pi* value.

# make a column of predicted values in our test data
pi_star <- coords(rocCurveForest, "best", ret = "threshold")$threshold[1]
pi_star
#going to use that pi_star cutoff to create the predictions
test.df$forest_pred <- as.factor(ifelse(pi_hat_rf >= pi_star, "Yes", "No"))


# Now let's make the Variable Importance Plot to help interpret
# the random forest.
# Because we used ranger instead of randomForest, we need to replicate
# what the varImpPlot command does. You can find that code in the 
# ranger_imp_plot.R file. 
source("ranger_imp_plot.R", local = TRUE)
rangerImpPlot(final_forest)
