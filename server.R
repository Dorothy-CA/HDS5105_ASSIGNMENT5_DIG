---
  title: '# HDS5105_ASSIGNMENT5_DIG Trial Shiny Application'
author: "Ahmad (26263509) & Dorothy (26247328)"
date: "2026-11-29"
output: html_document
--- 
  ```{r}
# Read in the DIG.csv file and store it in dig.df
dig.df <- read_csv("DIG.csv")
```

```{r}
# We should stick to the recommended variables from Assignment 4
# Select the specific 17 variables required
dig.df <- dig.df %>%
  select(
    ID, 
    TRTMT, 
    AGE, 
    SEX, 
    BMI, 
    KLEVEL, 
    CREAT, 
    DIABP, 
    SYSBP, 
    HYPERTEN, 
    CVD, 
    WHF, 
    DIG, 
    HOSP, 
    HOSPDAYS, 
    DEATH, 
    DEATHDAY
  )

# Convert each column to its most relevant data type (numeric and character)
dig.df <- dig.df %>% 
  mutate(
    ID = as.character(ID),
    TRTMT = as.numeric(TRTMT),
    AGE = as.numeric(AGE),
    SEX = as.numeric(SEX),
    BMI = as.numeric(BMI),
    KLEVEL = as.numeric(KLEVEL),
    CREAT = as.numeric(CREAT),
    DIABP = as.numeric(DIABP),
    SYSBP = as.numeric(SYSBP),
    HYPERTEN = as.numeric(HYPERTEN),
    CVD = as.numeric(CVD),
    WHF = as.numeric(WHF),
    DIG = as.numeric(DIG),
    HOSP = as.numeric(HOSP),
    HOSPDAYS = as.numeric(HOSPDAYS),
    DEATH = as.numeric(DEATH),
    DEATHDAY = as.numeric(DEATHDAY)
  )
```

```{r}
# view selected variables
view(dig.df) 
```

```{r}
install.packages("shiny")
```
dig.df <- dig.df %>%
  mutate(
    TRTMT = factor(TRTMT, levels = c(0, 1), labels = c("Placebo", "Treatment")),
    SEX = factor(SEX, levels = c(1, 2), labels = c("Male", "Female")),
    HYPERTEN = factor(HYPERTEN, levels = c(0, 1), labels = c("Without Hypertension", "Hypertension")),
    CVD = factor(CVD, levels = c(0, 1), labels = c("Without CVD Hospitalization", "CVD Hospitalization")),
    WHF = factor(WHF, levels = c(0, 1), labels = c("Without Worsening Heart Failure", "Worsening Heart Failure")),
    DIG = factor(DIG, levels = c(0, 1), labels = c("Without Digoxin Toxicity", "Digoxin Toxicity")),
    HOSP = factor(HOSP, levels = c(0, 1), labels = c("Without Hospitalization", "Hospitalized")),
    DEATH = factor(DEATH, levels = c(0, 1), labels = c("Alive", "Death"))
  )
