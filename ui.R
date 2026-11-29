
library(shiny)

ui <- fluidPage(
  # APPLICATION STYLING
  tags$head(
    tags$style(HTML("

      body {
        background-color: #F3F6FA;
        font-family: Arial, sans-serif;
        color: #243746;
      }

      h2, h3, h4 {
        color: #15354D;
        font-weight: 600;
      }

      /* Application header */

      .app-header {
        background-color: #15354D;
        color: white;
        padding: 25px 30px;
        border-radius: 10px;
        margin-top: 15px;
        margin-bottom: 25px;
      }

      .app-header h1 {
        color: white;
        font-size: 32px;
        font-weight: bold;
        margin-top: 8px;
        margin-bottom: 10px;
      }

      .app-header p {
        color: #DCE8EF;
        font-size: 15px;
        margin-bottom: 0;
      }

      .app-header .subtitle {
        color: #B8DCD9;
        font-size: 12px;
        letter-spacing: 2px;
      }

      /* Sidebar styling */

      .well {
        background-color: #FFFFFF;
        border: 1px solid #DCE4EC;
        border-radius: 10px;
        padding: 20px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.04);
      }

      /* Navigation tabs */

      .nav-tabs > li > a {
        color: #15354D;
        font-weight: 600;
        border-radius: 6px;
      }

      .nav-tabs > li.active > a,
      .nav-tabs > li.active > a:hover,
      .nav-tabs > li.active > a:focus {
        background-color: #15354D;
        color: white;
        border-color: #15354D;
      }

      .tab-content {
        padding-top: 20px;
      }

      /* Patient summary cards */

      .summary-card {
        background-color: white;
        border: 1px solid #DCE4EC;
        border-top: 4px solid #15354D;
        border-radius: 10px;
        padding: 18px;
        min-height: 120px;
        margin-bottom: 15px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
      }

      .summary-card h4 {
        font-size: 15px;
        margin-top: 5px;
        margin-bottom: 12px;
      }

      .summary-value {
        font-size: 30px;
        font-weight: bold;
        color: #15354D;
      }

      .digoxin-card {
        border-top-color: #168A91;
      }

      .digoxin-card .summary-value {
        color: #168A91;
      }

      .placebo-card {
        border-top-color: #64748B;
      }

      .placebo-card .summary-value {
        color: #64748B;
      }

      /* Plot and table containers */

      .content-panel {
        background-color: white;
        border: 1px solid #DCE4EC;
        border-radius: 10px;
        padding: 20px;
        margin-top: 15px;
        margin-bottom: 20px;
      }

      /* Explanatory text */

      .description {
        color: #64748B;
        font-size: 13px;
      }

      hr {
        border-top: 1px solid #DCE4EC;
      }

    "))
  ),
  # APPLICATION HEADER
  
  div(
    class = "app-header",
    
    div(
      class = "subtitle",
      "DIGITALIS INVESTIGATION GROUP TRIAL"
    ),
    
    h1("DIG Trial Explorer"),
    
    p(
      "An interactive exploration of patient characteristics,
      clinical measurements and treatment outcomes."
    )
  ),
  
  # ==========================================
  # APPLICATION LAYOUT
  # ==========================================
  
  sidebarLayout(
    
    # ========================================
    # SIDEBAR: PATIENT FILTERS
    # ========================================
    
    sidebarPanel(
      
      width = 3,
      
      h3("Patient Filters"),
      
      p(
        class = "description",
        "Select the patient population you wish to explore."
      ),
      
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
      
      p(
        class = "description",
        "These filters apply to all three tabs."
      )
      
    ),
    
    # ========================================
    # MAIN PANEL
    # ========================================
    
    mainPanel(
      
      width = 9,
      
      tabsetPanel(
        
        # ====================================
        # TAB 1: POPULATION OVERVIEW
        # ====================================
        
        tabPanel(
          
          "Population Overview",
          
          h3("Patient Population Overview"),
          
          p(
            class = "description",
            "Explore the demographic characteristics
            of the selected trial participants."
          ),
          
          # Patient summary cards
          
          fluidRow(
            
            column(
              3,
              div(
                class = "summary-card",
                h4("Patients Selected"),
                div(
                  class = "summary-value",
                  textOutput("patient_count")
                )
              )
            ),
            
            column(
              3,
              div(
                class = "summary-card",
                h4("Mean Age (years)"),
                div(
                  class = "summary-value",
                  textOutput("mean_age")
                )
              )
            ),
            
            column(
              3,
              div(
                class = "summary-card digoxin-card",
                h4("Digoxin Patients"),
                div(
                  class = "summary-value",
                  textOutput("digoxin_count")
                )
              )
            ),
            
            column(
              3,
              div(
                class = "summary-card placebo-card",
                h4("Placebo Patients"),
                div(
                  class = "summary-value",
                  textOutput("placebo_count")
                )
              )
            )
            
          ),
          
          # Age distribution
          
          div(
            class = "content-panel",
            
            h3("Age Distribution"),
            
            plotOutput(
              "age_plot",
              height = "400px"
            ),
            
            p(
              class = "description",
              "The histogram shows the age distribution
              of patients matching the selected filters."
            )
          )
          
        ),
        
        # ====================================
        # TAB 2: CLINICAL CHARACTERISTICS
        # ====================================
        
        tabPanel(
          
          "Clinical Characteristics",
          
          h3("Clinical Measurement Exploration"),
          
          p(
            class = "description",
            "Explore clinical measurements and compare
            their distributions across patient groups."
          ),
          
          # Clinical exploration controls
          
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
          
          # Clinical measurement comparison
          
          div(
            class = "content-panel",
            
            h3("Clinical Measurement Comparison"),
            
            plotOutput(
              "clinical_plot",
              height = "400px"
            ),
            
            p(
              class = "description",
              "The boxplot compares the distribution
              of the selected clinical measurement
              across patient groups."
            )
          )
          
        ),
        
        # ====================================
        # TAB 3: TREATMENT AND OUTCOMES
        # ====================================
        
        tabPanel(
          
          "Treatment and Outcomes",
          
          h3("Clinical Outcome Exploration"),
          
          p(
            class = "description",
            "Compare mortality, hospitalization and
            other clinical outcomes across patient groups."
          ),
          
          # Outcome exploration controls
          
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
          
          # Clinical outcome comparison
          
          div(
            class = "content-panel",
            
            h3("Clinical Outcome Comparison"),
            
            plotOutput(
              "outcome_plot",
              height = "400px"
            ),
            
            p(
              class = "description",
              "Percentages allow comparison between
              patient groups of different sizes."
            )
          ),
          
          # Clinical outcome summary table
          
          div(
            class = "content-panel",
            
            h3("Clinical Outcome Summary"),
            
            tableOutput("outcome_table"),
            
            p(
              class = "description",
              "The table summarizes patient counts and
              outcome percentages within each comparison group."
            )
          )
          
        )
        
      )
      
    )
    
  )
  
)