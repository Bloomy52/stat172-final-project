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

# On this odds ratio plot, we see that having the right tools or platforms 
# at your job, makes quite the significant impact on your odds of using 
# AI at work. 
# The next one (that isn't other) is Leadership activity or organizational
# changes, and that has an odds ratio of about 0.2. That means that the odds
# of someone using AI when they selected leadership activity or organizational
# change they were five times less likely to use AI in their workplace than
# those who said that having access to the right tools or platforms made their
# job easier over the past six months, holding all other factors constant.
# Looking at the 95% Confidence Interval we see that the odds of someone who 
# answered that leadership activity or organizational changes made their job 
# easier over the past six months were between 2.992 times and 7.901 times less
# likely to use AI at work.

oddsRatioPlot(m7, "ICorPM",
              title = "Odds Ratio and 95% Confidence Interval for 
Individual Contributors or People Managers")

# Looking at this plot, we see that compared to developers who are both
# people managers and individual contributors, we see that if you are a
# people manager, you are about 1.31 times more likely to use AI at work than
# someone who is both a people manager and individual contributor.
# Taking a look at the confidence interval, I am 95% Confident that the odds
# of only a people manager using AI at work is between 0.866 times and 2.033 
# times more likely to use AI at work than someone who is both a 
# people manager and individual contributor.
# Interestingly, those who are individual contributors are 1.61 times
# less likely to use AI at work compared to those who are both an
# individual contributor and a people manager. And we are 95% confident that
# the odds of someone who is only an individual contributor that 
# uses AI at work is somewhere between 1.364 and 1.89 times less likely to 
# use AI ar work than someone who is both a people manager and an
# individual contributor.

oddsRatioPlot(m7, "Employment",
        title = "Odds Ratio and 95% Confidence Interval for Employment Status",
        theme = theme_538())


# Looking at the employment variable, we see that compared to developers who
# are employed, the odds of a student using AI in their work is about 1.47
# times less likely to use AI than someone who is employed. I am 95%
# confident that a student is between 1.148 and 1.873 times less likely to use
# AI at school than someone who is employed.

# Let's look at a numerical variable: YearsCode.
plot_coding_experience(m7, 
                       title = "Predicted AI Use at Work by Coding Experience",
                       theme = theme_538())

odds.df["YearsCode",]
# Looking at our output, we see that we have an Odds Ratio of about 0.982,
# with a 95% confidence interval from about 0.978 to 0.986. 
# This means that for every additional year that a developer has been
# programming, their odds of using AI at work change by a factor of 0.982.
# We are 95% confident that the odds of someone using AI at work changes
# by a factor of 0.978 and 0.986 for every increase in the number of years
# a developer has programmed.



