# tree.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This file is for the tree. You can only run this AFTER running the 
# predictive.R file. I don't care about it, but if you want to use it
# for some random reason, by all means, be my guest.

stree <- rpart(AISelect ~ ., data = train.df, method = "class")

# now create the BIG BAD tree
stree_big <- rpart(AISelect ~ ., data = train.df, method = "class",
                   control = rpart.control(cp=0.0001, minsplit = 1))

printcp(stree_big)


# find optimal CP
optimalcp <- stree_big$cptable[which.min(stree_big$cptable[,"xerror"]), "CP"]
optimalcp
# optimal cp is 0.002595156

# prune our big bad tree
stree2 <- rpart::prune(stree_big, cp = optimalcp)

# plot our pruned tree
rpart.plot(stree2)
# unfortunately, our random tree isn't the easiest to read...,
# but I don't care about it.

# Let's predict our results
test.df$result_pred <- predict(stree2, test.df, type="class")
head(test.df) 
