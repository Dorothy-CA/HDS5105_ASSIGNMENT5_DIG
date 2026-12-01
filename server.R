server <- function(input, output, session) {
  
  
  # ==========================================
  # 1. RESET PATIENT FILTERS
  # ==========================================
  
  observeEvent(input$reset_filters, {
    
    updateSliderInput(
      session,
      inputId = "age",
      value = c(21, 90)
    )
    
    updateRadioButtons(
      session,
      inputId = "sex",
      selected = "All"
    )
    
    updateSelectInput(
      session,
      inputId = "treatment",
      selected = "All"
    )
    
    updateRadioButtons(
      session,
      inputId = "hypertension",
      selected = "All"
    )
    
  })
  
  
  # ==========================================
  # 2. PREPARE DATA FOR THE APPLICATION
  # ==========================================
  
  # Convert numeric codes or existing labels
  # into correctly labelled factors
  
  label_factor <- function(x, codes, labels) {
    
    x <- as.character(x)
    
    for (i in seq_along(codes)) {
      
      x[which(x == codes[i])] <- labels[i]
      
    }
    
    factor(x, levels = labels)
    
  }
  
  
  app_data <- DIG %>%
    
    mutate(
      
      AGE = as.numeric(as.character(AGE)),
      BMI = as.numeric(as.character(BMI)),
      KLEVEL = as.numeric(as.character(KLEVEL)),
      CREAT = as.numeric(as.character(CREAT)),
      SYSBP = as.numeric(as.character(SYSBP)),
      DIABP = as.numeric(as.character(DIABP)),
      
      TRTMT = label_factor(
        TRTMT,
        c("0", "1"),
        c("Placebo", "Digoxin")
      ),
      
      SEX = label_factor(
        SEX,
        c("1", "2"),
        c("Male", "Female")
      ),
      
      HYPERTEN = label_factor(
        HYPERTEN,
        c("0", "1"),
        c("Without Hypertension", "Hypertension")
      ),
      
      CVD = label_factor(
        CVD,
        c("0", "1"),
        c(
          "Without CVD Hospitalization",
          "CVD Hospitalization"
        )
      ),
      
      WHF = label_factor(
        WHF,
        c("0", "1"),
        c(
          "Without Worsening Heart Failure",
          "Worsening Heart Failure"
        )
      ),
      
      DIG = label_factor(
        DIG,
        c("0", "1"),
        c(
          "Without Digoxin Toxicity",
          "Digoxin Toxicity"
        )
      ),
      
      HOSP = label_factor(
        HOSP,
        c("0", "1"),
        c(
          "Without Hospitalization",
          "Hospitalized"
        )
      ),
      
      DEATH = label_factor(
        DEATH,
        c("0", "1"),
        c("Alive", "Death")
      )
      
    )
  
  
  # ==========================================
  # 3. REACTIVE PATIENT FILTERS
  # ==========================================
  
  filtered_data <- reactive({
    
    req(
      input$age,
      input$sex,
      input$treatment,
      input$hypertension
    )
    
    data <- app_data
    
    
    # Filter by age
    
    data <- data %>%
      
      filter(
        AGE >= input$age[1],
        AGE <= input$age[2]
      )
    
    
    # Filter by sex
    
    if (input$sex != "All") {
      
      data <- data %>%
        filter(SEX == input$sex)
      
    }
    
    
    # Filter by treatment group
    
    if (input$treatment != "All") {
      
      data <- data %>%
        filter(TRTMT == input$treatment)
      
    }
    
    
    # Filter by hypertension status
    
    if (input$hypertension != "All") {
      
      data <- data %>%
        filter(HYPERTEN == input$hypertension)
      
    }
    
    
    # Return filtered dataset
    
    data
    
  })
  
  
  # ==========================================
  # TAB 1: ABOUT THE STUDY
  # ==========================================
  
  # Static information displayed in ui.R.
  # No server outputs required.
  
  
  # ==========================================
  # TAB 2: POPULATION OVERVIEW
  # ==========================================
  
  
  # Total patient count
  
  output$patient_count <- renderText({
    
    nrow(filtered_data())
    
  })
  
  
  # Mean age
  
  output$mean_age <- renderText({
    
    data <- filtered_data()
    
    if (nrow(data) == 0 ||
        all(is.na(data$AGE))) {
      
      return("N/A")
      
    }
    
    round(mean(data$AGE, na.rm = TRUE), 1)
    
  })
  
  
  # Digoxin patient count
  
  output$digoxin_count <- renderText({
    
    sum(
      filtered_data()$TRTMT == "Digoxin",
      na.rm = TRUE
    )
    
  })
  
  
  # Placebo patient count
  
  output$placebo_count <- renderText({
    
    sum(
      filtered_data()$TRTMT == "Placebo",
      na.rm = TRUE
    )
    
  })
  
  
  # Age distribution histogram
  
  output$age_plot <- renderPlotly ({
    
    data <- filtered_data()
    
    validate(
      need(
        nrow(data) > 0,
        "No patients match the selected filters."
      )
    )
    
    p <- ggplot(
      data, 
      aes(x = AGE),) +
      
      geom_histogram(
        binwidth = 5,
        fill = "#168A91",
        colour = "white"
      ) +
      
      labs(
        title = "Age Distribution of Selected Patients",
        x = "Age (years)",
        y = "Number of Patients",
        caption = "Source: Digitalis Investigation Group (DIG) Trial"
      ) +
      
      theme_minimal()
    
    ggplotly(p) %>%
      config(
        displaylogo = FALSE, # to removes the small Plotly logo link from the toolbar so the chart looks cleaner
        # Hide tools that do not make any relevancy on histogram like lasso/box selection tools, while keeping the rest
        modeBarButtonsToRemove = list(
          "lasso2d",
          "select2d",
          "autoScale2d"
        )
      )
    
    
  })
  
  
  # ==========================================
  # TAB 3: CLINICAL CHARACTERISTICS
  # ==========================================
  
  
  # Clinical measurement labels
  
  clinical_labels <- c(
    
    BMI = "Body Mass Index",
    KLEVEL = "Serum Potassium",
    CREAT = "Serum Creatinine",
    SYSBP = "Systolic Blood Pressure",
    DIABP = "Diastolic Blood Pressure"
    
  )
  
  
  # Comparison group labels
  
  group_labels <- c(
    
    TRTMT = "Treatment Group",
    SEX = "Sex",
    HYPERTEN = "Hypertension Status"
    
  )
  
  
  # Clinical measurement boxplot
  
  output$clinical_plot <- renderPlot({
    
    req(
      input$clinical_variable,
      input$clinical_group
    )
    
    data <- filtered_data() %>%
      
      filter(
        !is.na(.data[[input$clinical_variable]]),
        !is.na(.data[[input$clinical_group]])
      )
    
    validate(
      need(
        nrow(data) > 0,
        "No clinical data match the selected filters."
      )
    )
    
    plot <- ggplot(
      
      data,
      
      aes(
        x = .data[[input$clinical_group]],
        y = .data[[input$clinical_variable]],
        fill = .data[[input$clinical_group]]
      )
      
    ) +
      
      geom_boxplot(alpha = 0.8) +
      
      labs(
        
        title = paste(
          clinical_labels[[input$clinical_variable]],
          "by",
          group_labels[[input$clinical_group]]
        ),
        
        x = group_labels[[input$clinical_group]],
        
        y = clinical_labels[[input$clinical_variable]]
        
      ) +
      
      theme_minimal() +
      
      theme(
        legend.position = "none"
      )
    
    
    # Assign treatment group colours
    
    if (input$clinical_group == "TRTMT") {
      
      plot <- plot +
        
        scale_fill_manual(
          values = c(
            "Placebo" = "#64748B",
            "Digoxin" = "#168A91"
          )
        )
      
    } else if (input$clinical_group == "SEX") {
      
      plot <- plot +
        
        scale_fill_manual(
          values = c(
            "Male" = "#64748B",
            "Female" = "#168A91"
          )
        )
      
    } else {
      
      plot <- plot +
        
        scale_fill_manual(
          values = c(
            "Without Hypertension" = "#64748B",
            "Hypertension" = "#168A91"
          )
        )
      
    }
    
    plot
    
  })
  
  
  # ==========================================
  # TAB 4: TREATMENT AND OUTCOMES
  # ==========================================
  
  
  # Clinical outcome labels
  
  outcome_labels <- c(
    
    DEATH = "Mortality",
    HOSP = "Any Hospitalization",
    CVD = "Cardiovascular Hospitalization",
    WHF = "Worsening Heart Failure Hospitalization",
    DIG = "Digoxin Toxicity Hospitalization"
    
  )
  
  
  # ==========================================
  # 4. REACTIVE CLINICAL OUTCOME SUMMARY
  # ==========================================
  
  outcome_summary <- reactive({
    
    req(
      input$outcome,
      input$compare_by
    )
    
    data <- filtered_data() %>%
      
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
          Patients / sum(Patients) * 100,
          1
        )
      ) %>%
      
      ungroup()
    
    data
    
  })
  
  
  # ==========================================
  # 5. CLINICAL OUTCOME BAR CHART
  # ==========================================
  
  output$outcome_plot <- renderPlot({
    
    data <- outcome_summary()
    
    validate(
      need(
        nrow(data) > 0,
        "No outcome data match the selected filters."
      )
    )
    
    
    # Obtain outcome categories
    
    outcome_levels <- levels(
      app_data[[input$outcome]]
    )
    
    
    # Assign outcome colours
    
    outcome_colours <- setNames(
      c("#B8DCD9", "#C65D57"),
      outcome_levels
    )
    
    
    # Create stacked percentage bar chart
    
    ggplot(
      
      data,
      
      aes(
        x = Group,
        y = Patients,
        fill = Outcome
      )
      
    ) +
      
      geom_col(
        position = "fill",
        width = 0.65
      ) +
      
      scale_y_continuous(
        labels = scales::percent
      ) +
      
      scale_fill_manual(
        values = outcome_colours
      ) +
      
      labs(
        
        title = paste(
          outcome_labels[[input$outcome]],
          "by",
          group_labels[[input$compare_by]]
        ),
        
        x = group_labels[[input$compare_by]],
        
        y = "Percentage of Patients",
        
        fill = "Clinical Outcome"
        
      ) +
      
      theme_minimal() +
      
      theme(
        legend.position = "bottom"
      )
    
  })
  
  
  # ==========================================
  # 6. CLINICAL OUTCOME SUMMARY TABLE
  # ==========================================
  
  output$outcome_table <- renderTable({
    
    data <- outcome_summary()
    
    validate(
      need(
        nrow(data) > 0,
        "No outcome data match the selected filters."
      )
    )
    
    data
    
  },
  
  digits = 1,
  striped = TRUE,
  bordered = TRUE,
  spacing = "m"
  
  )
  
  
  # ==========================================
  # 7. DOWNLOAD CLINICAL OUTCOME SUMMARY
  # ==========================================
  
  output$download_summary <- downloadHandler(
    
    filename = function() {
      
      paste0(
        "DIG_",
        input$outcome,
        "_by_",
        input$compare_by,
        "_",
        Sys.Date(),
        ".csv"
      )
      
    },
    
    content = function(file) {
      
      write.csv(
        outcome_summary(),
        file,
        row.names = FALSE
      )
      
    }
    
  )
  
  
}