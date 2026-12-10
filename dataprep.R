# dataprep.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only


# Subset data
# Claude was used to help me with understanding what columns, that did not have
# AI or Agent in the name, could inadvertently be a response variable that 
# would then predict AISelect which would be bad for the model as there would 
# be a response predicting a response. 
# Variables like Country and Gender were removed due to issues with variable 
# separation.


survey <- survey |> 
  select(-c(
    "LearnAI", "LearnAIHow", "EntSearchAdmired", "SecOpsAdmired",
    "JobEaseAI_1", "JobEaseAI_2", "JobEaseAI_3", "JobEaseAI_4", "JobEaseAI_5",
    "JobEaseAI_6", "JobEaseAI_7", "JobEaseAI_8", "JobEaseAI_9", "JobEaseAI_10",
    "JobDifficultyAI_1", "JobDifficultyAI_2", "JobDifficultyAI_3", 
    "JobDifficultyAI_4", "JobDifficultyAI_5", "JobDifficultyAI_6", 
    "JobDifficultyAI_7", "JobDifficultyAI_8", "JobDifficultyAI_9", 
    "JobDifficultyAI_10", "LanguagesUsedAI", "KnowMgmtUsedInAgenticWorkflows", 
    "EntSearchUsedInAgenticWorkflows", "SecOpsUsedInAgenticWorkflows",
    "LLMHaveWorkedWith", "LLMWantToWorkWith", "LLMUsedInAgents", "LLMAdmired",
    "BuildToolAI", "Disruption", "SOChange", "AIFreq_1", "AIFreq_2", 
    "AIFreq_3", "AIFreq_4", "AIDaily", "AISentiment", "AIComplex", "AITrust",
    "AIWorkCurrentlyUse", "AIWorkExpectMore", "AIWorkExpectLess", 
    "AIWorkDoNotPlanToUse", "AIWorkNotInWorkflow", "AIWorkNext", "AIToolCount", 
    "AIToolSwitch", "AIImpact_1", "AIImpact_2", "AIImpact_3", "AIImpact_4", 
    "AIImpact_5", "AIImpact_6", "AIImpact_7", "AISat_1", "AISat_2", "AISat_3", 
    "AISat_4", "AISat_5", "AISat_6", "AISat_7", "AIRetain",
    "AIMemHaveWorkedWith", "AIMemWantToUseNext6Months", "AIMemAdmired",
    "AIOrchHaveWorkedWith", "AIOrchWantToUseNext6Months", "AIOrchAdmired",
    "AIObsHaveWorkedWith", "AIObsWantToUseNext6Months", "AIObsAdmired",
    "AICodeAgentHaveWorkedWith", "AICodeAgentWantToUseNext6Months", 
    "AICodeAgentAdmired", "AINoCodeHaveWorkedWith", "KnowledgeA",
    "AINoCodeWantToUseNext6Months", "AINoCodeAdmired", "ToolCount",
    "AIAutomateHaveWorkedWith", "AIAutomateWantToUseNext6Months", 
    "AIAutomateAdmired", "AIUse", "AIAvoid", "AITry", "AIAdopt", "AIToken", 
    "AICost", "AICostPrompt", "KnowledgeSourceAI", "KnowAgentDelegate", 
    "KnowAgentTrust","Answers", "CommunitySkills", "ContextWork", 
    "ContextProblems", "LanguagesAdmired", "KnowMgmtAdmired",
    "LearnCodeHow", "CommunityGap", "TechDropDown", "DevIDEHaveWorkedWith",
    "DevIDEWantToWorkWith", "DevIDEAdmired", "CodeTestHaveWorkedWith", 
    "CodeTestWantToWorkWith", "CodeTestAdmired", "Currency", "Compensation",
    "Country", "Gender", "ConvertedCompYearly", "JobSat", "JobSatComplacent",
    "KnowledgeAcc_1", "KnowledgeAcc_2", "KnowledgeAcc_3","KnowledgeAcc_4", 
    "KnowledgeAcc_5", "KnowledgeAcc_6", "KnowledgeAcc_7", "KnowledgeAcc_8", 
    "KnowledgeAcc_9", "KnowledgeAcc_10", "KnowledgeAcc_11", "KnowledgeAcc_12",
    "KnowledgeAcc_13", "KnowledgeAcc_14", "KnowledgeAcc_15", "KnowledgeTime_1", 
    "KnowledgeTime_2", "KnowledgeTime_3", "KnowledgeTime_4", "KnowledgeTime_5",
    "KnowledgeTime_6", "KnowledgeTime_7", "KnowledgeTime_8", "KnowledgeTime_9",
    "KnowledgeTime_10", "KnowledgeTime_11", "KnowledgeTime_12", 
    "KnowledgeTime_13", "KnowledgeTime_14", "KnowledgeTime_15", 
    "KnowledgeSource_1", "KnowledgeSource_2", "KnowledgeSource_3",
    "KnowledgeSource_4", "KnowledgeSource_5", "KnowledgeSource_6",
    "KnowledgeSource_7", "KnowledgeSource_8", "KnowledgeSource_9",
    "KnowledgeSource_10", "KnowledgeSource_11", "KnowledgeSource_12",
    "KnowledgeSource_13", "KnowledgeSource_14", "KnowledgeSource_15",
    "PurchasePower"
  )) |> 
  drop_na("AISelect") |> 
  mutate(AISelect = ifelse(AISelect == "I don’t use AI tools", "No", "Yes"),
         # Codex helped come up with this code for looping to remove NAs from
         # non-numeric columns and set them to "Unanswered"
         across(where(~ is.character(.x) || is.factor(.x)),~ {
           x <- as.character(.x)
           x[is.na(x) | trimws(x) == ""] <- "Unanswered"
           x
         x = as.factor(x)}),
         AISelect = as.factor(AISelect),
         ai_bin = ifelse(AISelect == "Yes", 1, 0)) #binary-ize AISelect


# Impute the median for YearsCode and WorkExp
survey$YearsCode[is.na(survey$YearsCode)] <- 
  median(survey$YearsCode, na.rm = TRUE)

survey$WorkExp[is.na(survey$WorkExp)] <- 
  median(survey$WorkExp, na.rm = TRUE)

# I chose to remove the columns above because they has AI in them or something
# that could be used to influence AI. As noted above, I only used Claude to 
# advise me on the variables that didn't include AI or Agent in the name because
# AI and Agents go together and could have been used as a response variable
# to whether AI was used or not. Some of these other columns had issues that
# could have skewed the data in a negative way because of how they were 
# measured. For example, 'Currency' is an issue because it is measuring the
# local currency and not USD. Some of these other variables, like ones with
# IDE have options that are built around agentic coding. Another example
# is 'KnowledgeA'. KnowledgeA had numerous missing values from developers
# who did not answer this question. Leaving this variable in could have
# caused many issues by possibly misrepresenting the number of hours a
# developer actually spent looking for work information in a week. 
# ToolCount is also an issue because this is showing how many tools
# a developer used and if a developer used AI, they might be using
# more AI tools which might be an issue. Also, it had a chunk of missing
# values, so imputing it with the median could be misleading. 

# I chose to take all of the non-numeric columns that had a "" or NA and set
# them to "Unanswered" because that would then prevent a column which has a 
# significant amount of unanswered questions from being misinterpreted which
# could affect the results of the model.

# I chose to impute the median for YearsCode and WorkExp because they had
# a relatively low amount of missing values found in the dataset.
# Other numeric variables had a much larger percentage of missing values

# Let's fix some column answers
# OrgSize is a prime candidate.
survey$OrgSize <- fct_recode(survey$OrgSize,
  "Just me" = "Just me - I am a freelancer, sole proprietor, etc.",
  "<20"     = "Less than 20 employees",
  "20-99"   = "20 to 99 employees",
  "100-499" = "100 to 499 employees",
  "500-999" = "500 to 999 employees",
  "1k-4,999" = "1,000 to 4,999 employees",
  "5k-9,999" = "5,000 to 9,999 employees",
  "10k+"    = "10,000 or more employees",
  "Unknown" = "I don\u2019t know",
  "Unknown" = "Unanswered")

# I combined Unanswered and I Don't Know because they are both unknown
# values and they will make working with that data much easier. 


# Split Multi-Select Columns into their own respective columns to allow for
# easier modeling
# Codex was used to help with this R code on splitting multi-select
# columns. 

multi_select_cols <- c(
  "EmploymentAddl", "RoleFunctions",
  "LanguagesHaveWorkedWith", "LanguagesWantToWorkWith",
  "DatabasesHaveWorkedWith", "DatabasesWantToWorkWith", "DatabasesAdmired",
  "CloudPlatHaveWorkedWith", "CloudPlatWantToWorkWith", "CloudPlatAdmired",
  "WebFrameworkHaveWorkedWith", "WebFrameworkWantToWorkWith",
  "WebFrameworkAdmired",
  "CommPlatHaveWorkedWith", "CommPlatWantToWorkWith", "CommPlatAdmired",
  "KnowMgmtHaveWorkedWith", "KnowMgmtWantToWorkWith",
  "EntSearchHaveWorkedWith", "EntSearchWantToWorkWith",
  "SecOpsHaveWorkedWith", "SecOpsWantToWorkWith",
  "BuildTool", "AnswersTrust", "CommunityType",
  "KnowledgeQ", "TrustReason", "ContextSelect"
)

survey_clean <- survey

# Shorten the label for respondents who are Independent contractors,
# freelancers, or self-employed to allow it to show up on graphs
# easier.
survey_clean$Employment <- fct_recode(
  survey_clean$Employment,
  "Self-employed" = "Independent contractor, freelancer, or self-employed"
)


for (column in multi_select_cols) {
  
  # Split each person's answers at the semicolons
  answers <- strsplit(as.character(survey[[column]]), ";", fixed = TRUE)
  answers <- lapply(answers, trimws)
  
  # Find all possible answer choices
  choices <- unique(unlist(answers))
  choices <- choices[!is.na(choices) & choices != ""]
  
  for (choice in choices) {
    
    # Create a column name, such as LanguagesHaveWorkedWith_Python
    new_column <- paste(column, choice, sep = "_")
    
    # Record 1 if selected and 0 if not selected
    survey_clean[[new_column]] <- factor(
      ifelse(vapply(answers, function(x) choice %in% x, logical(1)),
             "Yes", "No"),
      levels = c("No", "Yes")
    )
  }
  
  # Remove the original column after splitting it
  survey_clean[[column]] <- NULL
}

names(survey_clean) <- make.names(names(survey_clean), unique = TRUE)

# The code above helps because some of the answers were multi-select
# and that causes an issue because developers could have selected options
# that would have created way too many variables when there aren't that
# many that should be like that. By splitting them up, we are able to 
# narrow down whether there is a specifc option that might help predict
# whether someone uses AI. 
# Note that the code above was written by Codex to help with cleaning 
# and separating the multi-select variables. 
