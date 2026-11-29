
library(shiny)

ui <- fluidPage(
  
  # Application title
  titlePanel("DIG Trial Explorer"),
  
  p("Exploring patient characteristics, clinical measurements
    and treatment outcomes in the Digitalis Investigation
    Group Trial."),
  
  sidebarLayout(
    
    # GLOBAL PATIENT FILTERS
    
    sidebarPanel(
      
      h3("Patient Filters"),
      
      p("Select the patient population you wish to explore."),
      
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
        selected = "All"
      ),
      
      # Hypertension status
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
      
      helpText("These filters apply to all three tabs."),
      
      width = 3
    ),
    
    # MAIN APPLICATION AREA
    
    mainPanel(
      
      tabsetPanel(
        
        id = "main_tabs",
        
        # TAB 1: POPULATION OVERVIEW
        
        tabPanel(
          
          "Population Overview",
          
          br(),
          
          h3("Patient Population Overview"),
          
          p("Explore the demographic characteristics
            of the selected trial participants."),
          
          fluidRow(
            
            column(
              3,
              wellPanel(
                h4("Patients Selected"),
                h2(textOutput("patient_count"))
              )
            ),
            
            column(
              3,
              wellPanel(
                h4("Mean Age"),
                h2(textOutput("mean_age"))
              )
            ),
            
            column(
              3,
              wellPanel(
                h4("Digoxin Patients"),
                h2(textOutput("digoxin_count"))
              )
            ),
            
            column(
              3,
              wellPanel(
                h4("Placebo Patients"),
                h2(textOutput("placebo_count"))
              )
            )
            
          ),
          
          hr(),
          
          h3("Age Distribution"),
          
          plotOutput("age_plot"),
          
          helpText(
            "The histogram shows the age distribution
            of patients matching the selected filters."
          )
          
        ),
        
        # TAB 2: CLINICAL CHARACTERISTICS
        
        tabPanel(
          
          "Clinical Characteristics",
          
          br(),
          
          h3("Clinical Measurement Exploration"),
          
          p("Explore how clinical measurements vary
            across different patient groups."),
          
          wellPanel(
            
            fluidRow(
              
              column(
                6,
                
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
                )
              ),
              
              column(
                6,
                
                selectInput(
                  inputId = "clinical_group",
                  label = "Compare by",
                  choices = c(
                    "Treatment group" = "TRTMT",
                    "Sex" = "SEX",
                    "Hypertension status" = "HYPERTEN"
                  ),
                  selected = "TRTMT"
                )
              )
              
            )
            
          ),
          
          h3("Clinical Measurement Comparison"),
          
          plotOutput("clinical_plot"),
          
          helpText(
            "Boxplots show the median, variability
            and potential outliers of the selected
            clinical measurement."
          )
          
        ),
        
        # TAB 3: TREATMENT AND OUTCOMES
        
        tabPanel(
          
          "Treatment and Outcomes",
          
          br(),
          
          h3("Clinical Outcome Exploration"),
          
          p("Compare mortality, hospitalization and
            other clinical outcomes across patient groups."),
          
          wellPanel(
            
            fluidRow(
              
              column(
                6,
                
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
                )
              ),
              
              column(
                6,
                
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
              )
              
            )
            
          ),
          
          h3("Clinical Outcome Comparison"),
          
          plotOutput("outcome_plot"),
          
          helpText(
            "Percentages allow comparison between
            patient groups of different sizes."
          ),
          
          hr(),
          
          h3("Clinical Outcome Summary"),
          
          tableOutput("outcome_table"),
          
          helpText(
            "The table displays patient counts and
            percentages within each comparison group.
            These comparisons are descriptive."
          )
          
        )
        
      ),
      
      width = 9
    )
    
  )
  
)