# STAT 172 Final Project
Do you use AI at work? IDK, but we're here to find out!

## My Research Question:
Can we identify developers who don’t currently use AI at work so we can invite them to use an AI coding tool?

## Dataset Choice
For this project, I chose to analyze the 2026 Stack Overflow Developer Survey dataset. You can find the original dataset archive [here](https://github.com/StackExchange/Survey/tree/main/packages/archive/2026). I will specifically be focusing on whether the developer said that they use AI in their work or not.

## Why?
I am a software developer who is well versed in the world of AI. In fact, I have used AI to code for me when I don't want to code something myself. A good example of that is [Nitro Sound Studio](https://www.github.com/Bloomy52/Nitro-Sound-Studio). I didn't want to code in C++ so I had Claude and Codex do it for me. 

Back to this, I naturally wanted to do something with software development, and I came across the 2026 Stack Overflow Developer Survey dataset. I was peruzing through the dataset and I came across the column `AISelect`. This column asks users whether (and how) they use AI in their work and I thought that would make a good project.

And now we have this wonderful mess of a repo :). Why does it look like this? Because I did all of this before thinking about organization. Check out another messy repo of mine [here](https://www.github.com/Bloomy52/ai-data-summarizer)!

## Repository Structure

```text
├── main.R                  # Entry point for the project
├── dataprep.R              # Cleans the survey data and recodes AISelect
├── predictive.R            # Splits the data, runs the models, and compares ROC curves
├── lasso-ridge.R           # Fits standard, lasso, and ridge logistic regression
├── tree.R                  # Fits and evaluates the decision tree
├── forest.R                # Tunes and evaluates the ranger random forest
├── ranger_imp_plot.R       # Helper for random forest variable importance
├── varImpGLM.R             # Creates importance plot and models based on importance
├── descriptive.R           # Interprets the GLM and creates descriptive plots
├── visualizations.R        # Shared plotting functions
├── tests/
│   └── rf_time_test.R      # Random forest timing benchmark
├── data/                   # Local folder for the raw survey data
│   └── survey_results_public.csv
├── renv/                   # Project environment bootstrap and settings
├── renv.lock               # Recorded R package versions
├── Final Project.Rproj     # RStudio project file
├── README.md               # This document you are reading right now :)
└── LICENSE                 # Who *actually* reads this? 
```

## Before You Begin
Before you can run this project, you will need the following:
* R version 4.3.1 or later
* Git
* RStudio (optional, but recommended)
* Stack Overflow Developer Survey 2026 dataset (The file name is `survey_results_public.csv`)

> [!NOTE]
> You will need to download the dataset from the link in the Dataset Choice section. You will then need to create a folder named data/ in the root of this project and place the dataset in that folder. The file path should look like this: `data/survey_results_public.csv`.

### Packages
This project uses an `renv` to manage packages to keep them consistent across different machines. When you open R, the environment will check to make sure that you have `renv` installed. If `renv` is not installed, the activation script will install it for you. It will even ask you if you would like to install the packages that are needed for this project if they are not already installed. In the event that it does not prompt you to install the packages, please run the following command in the R console.
```R
renv::restore()
```

## How to Run
It's actually very easy to do this. All you need to do is run the `main.R` script. This script will call all of the other scripts in the correct order. You can run this script in RStudio or in the R console. Or if you are using a terminal, you can run the following command:
```bash
Rscript main.R
```
See? Easy peasy.

### Visualizations
Sometimes R doesn't always like to run the visualizations in a script. If you run into this issue, you can look at the visualizations in the `figures/` folder. Or you can do it the fun way by calling the functions themselves from the code files. 

## Important Variables
Did you think I would just tell you the most important variables? Well, I won't. You will have to work for it. You can them somewhere in the codebase. Come back here and tell me when you found them. 

Go on. I'm waiting. 

## Key Findings
Seriously. I am not going to let you cheat. Just like the important variables, you will need to find them yourself. It's too much work to just list them here.

## AI Usage
AI was used for helping with understanding the dataset and for helping with certain visualizations. Any code for said help was noted with an `Assisted-by: ` trailer in the git commit message. 

## Contributing
We are thrilled that you considered contributing to this project! Unfortunately, this project is not open to contributions at this time.

## License
This R project is licensed under the GNU General Public License v3.0 Only. See the [LICENSE](LICENSE) file for more details.

## Data Attribution
The data used in this project was published by Stack Overflow under the [Open Database License (ODbL) 1.0](https://opendatacommons.org/licenses/odbl/1-0/); individual cell contents under the [Database Contents License (DbCL) 1.0](https://opendatacommons.org/licenses/dbcl/1-0/).

**Attribution**: _Stack Overflow Developer Survey_, Stack Exchange Inc.

The survey data used in this project is subject to its original licensing terms, independently of the licensed used for this project's source code. 

Psst. Did you ever find a few random easter eggs in the codebase? I hid some in there. Only some of you will understand what they mean. Hmm. Maybe that random C file actually means something. So if you want to take a look at it, find the random C file in the codebase. There are instructions in the C file for how to run the code.

Or if you want to cheat and find the most important variables, just look in the `figures/` folder to find the variable importance plot.