
library(shiny)

ui <- fluidPage(
  
  titlePanel("DIG Trial Explorer"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      h4("Patient demographics"),
      
      # Age range
      sliderInput(
        inputId = "age",
        label = "Select age range (years)",
        min = 21,
        max = 90,
        value = c(21, 90)
      ),
      
      # Sex
      radioButtons(
        inputId = "sex",
        label = "Select sex",
        choices = c("All", "Male", "Female"),
        selected = "All"
      ),
      
      hr(),
      
      h4("Treatment group"),
      
      # Treatment group
      selectInput(
        inputId = "treatment",
        label = "Select treatment group",
        choices = c("All", "Digoxin", "Placebo"),
        selected = "All",
        multiple = FALSE
      ),
      
      hr(),
      
      h4("Clinical characteristics"),
      
      # Body mass index
      sliderInput(
        inputId = "bmi",
        label = "Select BMI range (kg/m²)",
        min = 14,
        max = 63,
        value = c(14, 63),
        step = 0.5
      ),
      
      # Hypertension
      radioButtons(
        inputId = "hypertension",
        label = "History of high blood pressure",
        choices = c("All", "Yes", "No"),
        selected = "All"
      )
      
    ),
    
      # Select Clinical Measurement
      selectInput(
        inputId = "clinical", 
        label = "Select clinical measurement",
        choices = c("Body mass index" = "BMI", 
                    "Serum potassium" = "KLEVEL",
                    "Serum creatinine" = "CREAT",
                    "Systolic blood pressure" = "SYSBP",
                    "Diastolic blood pressure" = "DIABP")
      )
  ),
    
    mainPanel(
      
    )
    
  )
  

