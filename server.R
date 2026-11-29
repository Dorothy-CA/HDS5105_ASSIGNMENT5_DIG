server <- function(input, output) {
  
  # Reactive patient filtering
  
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
  
  
  # TAB1 POPULATION OVERVIEW
  
  # Total patients
  
  output$patient_count <- renderText({
    nrow(filtered_data())
  })
  
  
  # Mean age
  
  output$mean_age <- renderText({
    
    if (nrow(filtered_data()) == 0) {
      return("N/A")
    }
    
    round(mean(filtered_data()$AGE, na.rm = TRUE), 1)
  })
  
  
  # Digoxin patients
  
  output$digoxin_count <- renderText({
    
    sum(
      filtered_data()$TRTMT == "Digoxin",
      na.rm = TRUE
    )
  })
  
  
  # Placebo patients
  
  output$placebo_count <- renderText({
    
    sum(
      filtered_data()$TRTMT == "Placebo",
      na.rm = TRUE
    )
  })
  
  
  # Age distribution
  
  output$age_plot <- renderPlot({
    
    validate(
      need(
        nrow(filtered_data()) > 0,
        "No patients match the selected filters."
      )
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
  
  
  # TAB 2 CLINICAL CHARACTERISTICS
  
  # Clinical measurement comparison
  
  output$clinical_plot <- renderPlot({
    
    req(input$clinical_variable, input$clinical_group)
    
    data <- filtered_data() %>%
      filter(
        !is.na(.data[[input$clinical_variable]]),
        !is.na(.data[[input$clinical_group]])
      )
    
    validate(
      need(
        nrow(data) > 0,
        "No available data for this selection."
      )
    )
    
    ggplot(
      data,
      aes(
        x = .data[[input$clinical_group]],
        y = .data[[input$clinical_variable]],
        fill = .data[[input$clinical_group]]
      )
    ) +
      geom_boxplot() +
      labs(
        x = input$clinical_group,
        y = input$clinical_variable
      ) +
      theme_minimal() +
      theme(legend.position = "none")
  })
  
  
  # TAB3 TREATMENT AND OUTCOMES
  
  #Clinical outcome comparison
  
  output$outcome_plot <- renderPlot({
    
    req(input$outcome, input$compare_by)
    
    data <- filtered_data() %>%
      filter(
        !is.na(.data[[input$outcome]]),
        !is.na(.data[[input$compare_by]])
      )
    
    validate(
      need(
        nrow(data) > 0,
        "No available data for this selection."
      )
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