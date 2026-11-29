
library(shiny)

ui <- fluidPage(
  
  titlePanel("DIG Trial Explorer"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      # Patient population
      h4("Patient Population"),
      
      sliderInput(
        inputId = "age",
        label = "Select age range (years)",
        min = 21,
        max = 90,
        value = c(21, 90)
      ),
      
      radioButtons(
        inputId = "sex",
        label = "Select sex",
        choices = c("All", "Male", "Female"),
        selected = "All"
      ),
      
      selectInput(
        inputId = "treatment",
        label = "Select treatment group",
        choices = c("All", "Placebo", "Digoxin"),
        selected = "All"
      ),
      
      radioButtons(
        inputId = "hypertension",
        label = "Select hypertension status",
        choices = c(
          "All",
          "Without Hypertension",
          "Hypertension"
        ),
        selected = "All"
      ),
      
      hr(),
      
      # Clinical exploration
      h4("Clinical Exploration"),
      
      selectInput(
        inputId = "clinical",
        label = "Select clinical measurement",
        choices = c(
          "Body mass index" = "BMI",
          "Serum potassium" = "KLEVEL",
          "Serum creatinine" = "CREAT",
          "Systolic blood pressure" = "SYSBP",
          "Diastolic blood pressure" = "DIABP"
        ),
        selected = "CREAT"
      ),
      
      hr(),
      
      # Outcome exploration
      h4("Outcome Exploration"),
      
      selectInput(
        inputId = "outcome",
        label = "Select clinical outcome",
        choices = c(
          "Mortality" = "DEATH",
          "Any hospitalization" = "HOSP",
          "Cardiovascular hospitalization" = "CVD",
          "Worsening heart failure hospitalization" = "WHF",
          "Digoxin toxicity hospitalization" = "DIG"
        ),
        selected = "WHF"
      ),
      
      selectInput(
        inputId = "group",
        label = "Compare by",
        choices = c(
          "Treatment group" = "TRTMT",
          "Sex" = "SEX",
          "Hypertension status" = "HYPERTEN"
        ),
        selected = "TRTMT"
      )
      
    ),
    
    mainPanel(
      
    )
    
  )
  
)