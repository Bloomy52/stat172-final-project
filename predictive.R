# predictive.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This file is for the random forests and such

RNGkind(sample.kind = "default")
set.seed(20020916)
# we're putting 70% into training (and the remaining 30% into test)
train.idx <- sample(x = 1:nrow(survey_clean), size = 0.7*nrow(survey_clean))
train.df <- survey_clean[train.idx,]
# remove ResponseId (and ai_bin) since it is useless
train_glm.df <- subset(train.df, select = -c(ResponseId, AISelect)) # GLM Use
train.df <- subset(train.df, select = -c(ResponseId, ai_bin))

test.df <- survey_clean[-train.idx,]
test_glm.df <- subset(test.df, select = -c(ResponseId, AISelect)) # GLM Use
test.df <- subset(test.df, select = -c(ResponseId, ai_bin))

# Run the Random Tree Code
source("tree.R", local = TRUE)

# Run the Random Forest Code
source("forest.R", local = TRUE)

# Run Penalized Regression Code
source("lasso-ridge.R", local = TRUE)


# Combine ROC curve
roc_data <- rbind(mle_data, lasso_data, ridge_data, tree_data, forest_data)
plot_combined_roc(roc_data, title = "ROC Curve and AUC Comparison by Model", 
                  theme_538())

# When looking at this graph comparing the ROC Curves and AUC values by the 
# models, we find that the Lasso model has the highest AUC at 0.834.
# We also see though that our Random Forest AUC and the MLE AUC are neck
# and neck with each other with an AUC of 0.806 and 0.807, respectively.
# The Random Tree model has an AUC of 0.622 which is the lowest AUC out of
# the models we created.
# For the descriptive model, I am going to base it off of the variable 
# importance plot which we will use from the Random Forest since that is
# easiest to create a model with only the most important variables while
# still predicting things well.







