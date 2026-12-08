# rf_time_test.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

library(randomForest)

# Most of this file was written by Codex to show the difference between 
# using the randomForests package and using the ranger package for 
# creating random forests. I wrote the comments/documentation and
# touched it up to make it look nicer and to actually benchmark
# what the workflow would look like.

# I decided to do the measurements with 100 trees with an mtry value of 28
# so things don't take too long to do the calculations and such :). 
# You can change the values according to your specifications

# Ranger's num.threads value was set to 8. You may need to change this
# based on the number of threads your CPU has. You can find out how many
# cores your CPU has using this command. 
parallel::detectCores(logical = TRUE)
# Then a good baseline is to divide the number of cores by two and 
# you can use that for your num.threads value.

# NOTE:
# You need to have already run the test/train split code in predictive.R
# for this test to work.
trees = 100L
mtry_value = 28L
numThreads = 8


RNGkind(sample.kind = "default")
set.seed(20020916)


rf_time <- system.time({
  rf_fit <- randomForest(
    AISelect ~ ., 
    data = train.df,
    ntree = trees, 
    mtry = mtry_value, 
    importance = TRUE
  )
})

ranger_time <- system.time({
  ranger_fit <- ranger(
    AISelect ~ ., 
    data = train.df,
    num.trees = trees, 
    mtry = mtry_value, 
    importance = "permutation",
    num.threads = numThreads
  )
})

seconds <- c(
  randomForest = unname(rf_time["elapsed"]),
  ranger = unname(ranger_time["elapsed"])
)

# Measured Seconds for 100 Trees
seconds
# Estimated deconds for 1000 Trees
seconds * (1000 / trees)          
# Speedup Factor: Means how much faster Ranger would have been
seconds["randomForest"] / seconds["ranger"] 
