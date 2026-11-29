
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
        inputId = "clinical_variable",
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
        inputId = "compare_by",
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
      
      # Patient population overview
      h3("Patient Population Overview"),
      
      fluidRow(
        
        column(3,
               h4("Patients Selected"),
               textOutput("patient_count")
        ),
        
        column(3,
               h4("Mean Age"),
               textOutput("mean_age")
        ),
        
        column(3,
               h4("Digoxin Patients"),
               textOutput("digoxin_count")
        ),
        
        column(3,
               h4("Placebo Patients"),
               textOutput("placebo_count")
        )
        
      ),
      
      hr(),
      
      # Age distribution
      h3("Age Distribution"),
      
      plotOutput("age_plot"),
      
      hr(),
      
      # Clinical measurement comparison
      h3("Clinical Measurement Comparison"),
      
      plotOutput("clinical_plot"),
      
      hr(),
      
      # Clinical outcome comparison
      h3("Clinical Outcome Comparison"),
      
      plotOutput("outcome_plot"),
      
      hr(),
      
      # Clinical outcome summary table
      h3("Clinical Outcome Summary"),
      
      tableOutput("outcome_table")
      
    )
    
  )
  
)