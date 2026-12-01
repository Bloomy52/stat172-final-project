# tree.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This is the R Code for running the random tree

stree <- rpart(AISelect ~ ., data = train.df, method = "class")

# now create the BIG BAD tree
stree_big <- rpart(AISelect ~ ., data = train.df, method = "class",
                   control = rpart.control(cp=0.0001, minsplit = 1))


# find optimal CP
optimalcp <- stree_big$cptable[which.min(stree_big$cptable[,"xerror"]), "CP"]
optimalcp
# optimal cp is 0.002960039

# prune our big bad tree
stree2 <- rpart::prune(stree_big, cp = optimalcp)

# plot our pruned tree
rpart.plot(stree2)
# unfortunately, our random tree isn't the easiest to read...,
# but I don't care about it.

# Let's do the ROC AUC stuff
pi_hat_t <- predict(stree2, test.df, type="prob")[,"Yes"]
rocCurveTree <- roc(response = test.df$AISelect, predictor = pi_hat_t,
                levels = c("No", "Yes"))

plot(rocCurveTree, print.thres = TRUE, print.auc = TRUE, 
     main = "ROC Curve of Random Tree Model")

# If we set the pi* to 0.872, we would achieve a specificity of 0.409 
# and a sensitivity of 0.811. 
# That is, we will predict a user to not use AI 40.9% of the time when they
# do not use AI. Also, we will predict a user to use AI 81.1% of the time
# when they actually use AI.
# The area under the curve is 0.620.

# make data frame of Random Tree
tree_data <- data.frame(
  Model = "Random Tree",
  Specificity = rocCurveTree$specificities,
  Sensitivity = rocCurveTree$sensitivities,
  AUC = as.numeric(rocCurveTree$auc)
)

# Let's predict our results
test.df$tree_pred <- predict(stree2, test.df, type="class")
head(test.df$tree_pred) 
table(test.df$tree_pred, test.df$AISelect)
