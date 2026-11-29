
library(shiny)

ui <- fluidPage(
  
  titlePanel("DIG Trial Explorer"),
  
  sidebarLayout(
    
    sidebarPanel(
      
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
      
      # Treatment group
      selectInput(
        inputId = "treatment",
        label = "Select treatment group",
        choices = c("All", "Digoxin", "Placebo"),
        selected = "All",
        multiple = FALSE
      )
      
    ),
    
    mainPanel(
      
    )
    
  )
  
)

