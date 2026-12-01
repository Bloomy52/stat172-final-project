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

# Run Variable Importance GLM Code
source("varImpGLM.R", local = TRUE)

# Run Penalized Regression Code
source("lasso-ridge.R", local = TRUE)

# Combine ROC curve
roc_data <- rbind(mle_data, lasso_data, ridge_data, tree_data, forest_data)
plot_combined_roc(roc_data, title = "ROC Curve and AUC Comparison by Model", 
                  theme_538())








