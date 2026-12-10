# main.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

rm(list = ls())

# Load Packages
library(tidyverse)
library(rpart)
library(rpart.plot)
library(pROC)
library(tidymodels)
library(ranger)
library(glmnet)
library(ggthemes)
library(ggeffects)
library(forcats)
source("visualizations.R", local = TRUE) # load in visualizations

# Load Data
survey <- read.csv("data/survey_results_public.csv", 
                 stringsAsFactors = TRUE)

# Source the dataprep file
source("dataprep.R", local = TRUE)

source("predictive.R", local = TRUE)

# Create the GLM Model using the Variable Importance Plot
source("varImpGLM.R", local = TRUE)

source("descriptive.R", local = TRUE)








