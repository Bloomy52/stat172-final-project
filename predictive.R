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
# remove ResponseId since it is useless
train.df <- subset(train.df, select = -c(ResponseId))
test.df <- survey_clean[-train.idx,]
test.df <- subset(test.df, select = -c(ResponseId))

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
                   num.trees = 1000, #fit B=1000 classification trees 
                   mtry = 29,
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

