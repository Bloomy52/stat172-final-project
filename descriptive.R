# descriptive.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This is for the GLM code found in varImpGLM.
# This code uses "m6". Find more information about "m6"
# in the varImpGLM.R file.

coef(m7) #extract coefficients
beta <- coef(m7)
#exponentiate coefficients
exp(beta)
#confidence intervals
confint(m7) #these are likelihood based!!!
exp(confint(m7))

odds.df <- as.data.frame(exp(cbind(OR = coef(m7), confint(m7))))

# Let's make some visualizations!

# Based on the Variable Importance Plot, our two most important variables
# are JobEase and ICorPM Our third most important variable is Employment
# and our fourth most important variable is 
# CommPlatHaveWorkedWith_Stack.Exchange. Both of those two variables could 
# also be a good way to see if they can predict AISelect,

# Let's make a Lollipop and Dot Plot for Job Ease
plot_ai_lollipop(m7, "JobEase", "Job Ease")
plot_ai_dot(m7, "JobEase", "Job Ease")

# Looking at our Lollipop and Dot Plots, we see that of the users who answered
# that having access to the right tools or platforms made their job easier
# in the past six months, our model predicts that out of 100 users who 
# responded that way, 98% of those users use AI in some form. 

# Now let's make a Lollipop and Dot Plot for IC or PM
# IC stands for Induvidual Contributor and PM stands for People Manager
plot_ai_lollipop(m7, "ICorPM", "IC or PM")
plot_ai_dot(m7, "ICorPM", "IC or PM")

# Looking at whether someone is an Individual Contributor or People Manager,
# we see that out of 100 users who answered that they were just an individual
# contributor, our model predicts that 96 of them will use AI in some form. 
# For people managers, it is even higher with our model predicting that 98
# of those users will use AI in some form. 

# What about Employment and Stack Exchange?
plot_ai_lollipop(m7, "Employment", "Employment")
plot_ai_dot(m7, "Employment", "Employment")

plot_ai_lollipop(m7, "CommPlatHaveWorkedWith_Stack.Exchange", 
                 "Having Worked with Stack Exchange")
plot_ai_dot(m7, "CommPlatHaveWorkedWith_Stack.Exchange", 
            "Having Worked with Stack Exchange")


# Let's make some odds ratio plots for JobEase and ICorPM
oddsRatioPlot(m7, "JobEase", 
              title = "Odds Ratio and 95% Confidence Interval for Job Ease")

oddsRatioPlot(m7, "ICorPM",
              title = "Odds Ratio and 95% Confidence Interval for IC or PM")

