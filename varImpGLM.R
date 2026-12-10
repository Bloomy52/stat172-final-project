# varImpGLM.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# Now let's make the Variable Importance Plot to help interpret
# the random forest.
vi <- as.data.frame(ranger::importance(final_forest))

labels <- c(
  JobEase = "What made work easier",
  ICorPM = "Individual contributor or manager",
  Employment = "Employment status",
  CommPlatHaveWorkedWith_Stack.Exchange = "Stack Exchange use",
  SOAccount = "Has a Stack Overflow account",
  TechBudget = "Change in department budget",
  YearsCode = "Years of coding experience",
  CommPlatHaveWorkedWith_Stack.Overflow = "Stack Overflow use",
  Industry = "Industry",
  Age = "Age",
  SOYears = "Years using Stack Overflow",
  CommPlatHaveWorkedWith_LinkedIn = "LinkedIn use"
)

# Codex helped me with this code.
vi_plot <- vi
matched <- rownames(vi_plot) %in% names(labels)
rownames(vi_plot)[matched] <- unname(labels[rownames(vi_plot)[matched]])

varImpBar(
  vi_plot,
  title = "Which Variables Mattered Most to the Random Forest?",
  theme = theme_538()
)

# Looking at the Variable Importance Plot from the Random Forest,
# we see the 12 most important variables. From this, we will 
# a model and use the BIC to see the best model we can get

m1 <- glm(ai_bin ~ JobEase, data = survey_clean,
          family = binomial(link = "logit"))
BIC(m1) #BIC of m1 = 14635.46

m2 <- glm(ai_bin ~ JobEase + ICorPM, 
          data = survey_clean, family = binomial(link = "logit"))
BIC(m2) #BIC of m2 = 14599.41

m3 <- glm(ai_bin ~ JobEase + ICorPM + Employment, 
          data = survey_clean, family = binomial(link = "logit"))
BIC(m3) #BIC of m3 = 14587.34

m4 <- glm(ai_bin ~ JobEase + ICorPM + Employment + 
            CommPlatHaveWorkedWith_Stack.Exchange,
          data = survey_clean, family = binomial(link = "logit"))
BIC(m4) #BIC of m4 = 14424.05

m5 <- glm(ai_bin ~ JobEase + ICorPM + Employment +
            CommPlatHaveWorkedWith_Stack.Exchange + SOAccount,
          data = survey_clean, family = binomial(link = "logit"))
BIC(m5) #BIC of m5 = 14143.02

m6 <- glm(ai_bin ~ JobEase + ICorPM + Employment +
            CommPlatHaveWorkedWith_Stack.Exchange + SOAccount +
            TechBudget,
          data = survey_clean, family = binomial(link = "logit"))
BIC(m6) #BIC of m6 = 14107.05

m7 <- glm(ai_bin ~ JobEase + ICorPM + Employment +
            CommPlatHaveWorkedWith_Stack.Exchange + SOAccount +
            TechBudget + YearsCode,
          data = survey_clean, family = binomial(link = "logit"))
BIC(m7) #BIC of m7 = 14034.89

m8 <- glm(ai_bin ~ JobEase + ICorPM + Employment +
            CommPlatHaveWorkedWith_Stack.Exchange + SOAccount +
            TechBudget + YearsCode +
            CommPlatHaveWorkedWith_Stack.Overflow,
          data = survey_clean, family = binomial(link = "logit"))
BIC(m8) # BIC of m8 = 14043.36


# m7 has the lowest BIC so it wasn't worth it to add the eigth variable
# so our final logistic model is going to be m6 with the following varaibles:
# JobEase, ICorPM, Employment, CommPlatHaveWorkedWith_Stack.Exchange,
# SOAccount, TechBudget, and YearsCode

summary(m7)

# Now that we found our Descriptive Model, we will move to the
# descriptive.R file to create our visualizations and
# interpretations for the model.






