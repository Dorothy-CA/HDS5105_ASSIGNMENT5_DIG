library(shiny)
library(tidyverse)
# Import the DIG dataset
dig.df <- read_csv("data/DIG.csv")
# Select the relevant variables
dig.df <- dig.df %>%
  select(
    ID, TRTMT, AGE, SEX, BMI,
    KLEVEL, CREAT, DIABP, SYSBP,
    HYPERTEN, CVD, WHF, DIG,
    HOSP, HOSPDAYS, DEATH, DEATHDAY
  )
# Convert variables to appropriate data types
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
# Label categorical variables
dig.df <- dig.df %>%
  mutate(
    TRTMT = factor(
      TRTMT,
      levels = c(0, 1),
      labels = c("Placebo", "Digoxin")
    ),
    SEX = factor(
      SEX,
      levels = c(1, 2),
      labels = c("Male", "Female")
    ),
    HYPERTEN = factor(
      HYPERTEN,
      levels = c(0, 1),
      labels = c("Without Hypertension", "Hypertension")
    ),
    CVD = factor(
      CVD,
      levels = c(0, 1),
      labels = c("Without CVD Hospitalization",
                 "CVD Hospitalization")
    ),
    WHF = factor(
      WHF,
      levels = c(0, 1),
      labels = c("Without Worsening Heart Failure",
                 "Worsening Heart Failure")
    ),
    DIG = factor(
      DIG,
      levels = c(0, 1),
      labels = c("Without Digoxin Toxicity",
                 "Digoxin Toxicity")
    ),
    HOSP = factor(
      HOSP,
      levels = c(0, 1),
      labels = c("Without Hospitalization",
                 "Hospitalized")
    ),
    DEATH = factor(
      DEATH,
      levels = c(0, 1),
      labels = c("Alive", "Death")
    )
  )
# Define the server
server <- function(input, output) {
  # Reactive filtering
  filtered_data <- reactive({
    data <- dig.df %>%
      filter(
        AGE >= input$age[1],
        AGE <= input$age[2]
      )
    if (input$sex != "All") {
      data <- data %>%
        filter(SEX == input$sex)
    }
    if (input$treatment != "All") {
      data <- data %>%
        filter(TRTMT == input$treatment)
    }
    if (input$hypertension != "All") {
      data <- data %>%
        filter(HYPERTEN == input$hypertension)
    }
    data
  })
# Patient population overview
  output$patient_count <- renderText({
    nrow(filtered_data())
  })
  output$mean_age <- renderText({
    if (nrow(filtered_data()) == 0) {
      return("N/A")
    }
    round(mean(filtered_data()$AGE, na.rm = TRUE), 1)
  })
  output$digoxin_count <- renderText({
    sum(filtered_data()$TRTMT == "Digoxin",
        na.rm = TRUE)
  })
  output$placebo_count <- renderText({
    sum(filtered_data()$TRTMT == "Placebo",
        na.rm = TRUE)
  })
  # Age distribution
  output$age_plot <- renderPlot({
    validate(
      need(nrow(filtered_data()) > 0,
           "No patients match the selected filters.")
    )
    ggplot(filtered_data(), aes(x = AGE)) +
      geom_histogram(
        binwidth = 5,
        fill = "steelblue",
        colour = "white"
      ) +
      labs(
        x = "Age (years)",
        y = "Number of patients"
      ) +
      theme_minimal()
  })
  #Clinical measurement comparison
  output$clinical_plot <- renderPlot({
    req(input$clinical_variable, input$compare_by)
    data <- filtered_data() %>%
      filter(
        !is.na(.data[[input$clinical_variable]]),
        !is.na(.data[[input$compare_by]])
      )
    validate(
      need(nrow(data) > 0,
           "No available data for this selection.")
    )
    ggplot(
      data,
      aes(
        x = .data[[input$compare_by]],
        y = .data[[input$clinical_variable]],
        fill = .data[[input$compare_by]]
      )
    ) +
      geom_boxplot() +
      labs(
        x = input$compare_by,
        y = input$clinical_variable
      ) +
      theme_minimal() +
      theme(legend.position = "none")
  })
  # Clinical outcome comparison
  output$outcome_plot <- renderPlot({
    req(input$outcome, input$compare_by)
    data <- filtered_data() %>%
      filter(
        !is.na(.data[[input$outcome]]),
        !is.na(.data[[input$compare_by]])
      )
    validate(
      need(nrow(data) > 0,
           "No available data for this selection.")
    )
    ggplot(
      data,
      aes(
        x = .data[[input$compare_by]],
        fill = .data[[input$outcome]]
      )
    ) +
      geom_bar(position = "fill") +
      scale_y_continuous(
        labels = scales::percent
      ) +
      labs(
        x = input$compare_by,
        y = "Percentage of patients",
        fill = "Clinical outcome"
      ) +
      theme_minimal()
  })
  # Clinical outcome summary table
  output$outcome_table <- renderTable({
    req(input$outcome, input$compare_by)
    filtered_data() %>%
      filter(
        !is.na(.data[[input$outcome]]),
        !is.na(.data[[input$compare_by]])
      ) %>%
      group_by(
        Group = .data[[input$compare_by]],
        Outcome = .data[[input$outcome]]
      ) %>%
      summarise(
        Patients = n(),
        .groups = "drop"
      ) %>%
      group_by(Group) %>%
      mutate(
        Percentage = round(
          Patients / sum(Patients) * 100, 1
        )
      ) %>%
      ungroup()
  })
}