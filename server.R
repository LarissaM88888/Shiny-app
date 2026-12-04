
library(ggplot2)

server <- function(input, output, session) {
  
  # --------------------------------
  # DATA PREPARATION
  # --------------------------------
  
  source("data_preparation.R")
  
  # ----------------------------
  # OVERVIEW TAB
  # ----------------------------
  
  # filter data based on app inputs
  dig_data <- reactive({
    
    data <- dig
    
    # treatment
    if (input$treatment_filter != "All Groups") {
      data <- data %>% filter(Treatment == input$treatment_filter)
    }
    
    
    # sex
    if (input$sex_filter != "All") {
      data <- data %>% filter(Sex == input$sex_filter)
    }
    
    data
  })
  
  # treatment group distribution
  output$treatment_distribution_plot <- renderPlot(
    ggplot(data = dig_data(),
           mapping = aes(x = Treatment, fill = Treatment)) +
      geom_bar(alpha = 0.4) + 
      labs(title = "Treatment Group Distribution",
           fill = "Treatment Group",
           x = "Treatment Group",
           y = "Number of Patients") +
      theme_minimal()
  )

  # ----------------------------
  # DATA OVERVIEW TAB
  # ----------------------------
  
  # summary statistics
  output$summary_table <- renderTable({
    
    data <- dig_data()
    
    data %>% summarise(
      Participants = n(),
      MEAN_AGE = round(mean(AGE, na.rm = TRUE), 2),
      SD_AGE = round(sd(AGE, na.rm = TRUE), 2),
      MEAN_BMI = round(mean(BMI, na.rm = TRUE), 2),
      SD_BMI = round(sd(BMI, na.rm = TRUE), 2),
      MEAN_KLEVEL = round(mean(KLEVEL, na.rm = TRUE), 2),
      SD_KLEVEL = round(sd(KLEVEL, na.rm = TRUE), 2),
      MEAN_CREAT = round(mean(CREAT, na.rm = TRUE), 2),
      SD_CREAT = round(sd(CREAT, na.rm = TRUE), 2)
    ) %>%
      pivot_longer(
        cols = -Participants,
        names_to = c(".value", "Variable"),
        names_pattern = "(MEAN|SD)_(.*)"
      ) %>%
      rename(`Number of Participants` = Participants,
             `Standard Deviation` = SD,
             Mean = MEAN) %>%
      select(Variable, `Number of Participants`, Mean, `Standard Deviation`)
  })
  
  # data structure
  output$structure_table <- renderTable({
    
    data <- dig_data()
    
    data.frame(
      Variable = names(data),
      Data_Type = sapply(data, function(x) class(x)[1]),
      Missing_Values = sapply(data, function(x) sum(is.na(x)))
    )
    
  })
    
  # participant data
    output$data_table <- renderTable({
      
      data <- dig_data()
      
      head(data, 20)
    },
    striped = TRUE, bordered = TRUE, hover = TRUE)
    
    # ----------------------------
    # PARTICIPANT CHARACTERISTICS
    # ----------------------------
    
    # age distribution
    output$age_distribution_plot <- renderPlot({
      ggplot(data = dig_data(),
             mapping = aes(x = AGE)) +
        geom_histogram(bins = 25,
                       fill = "royalblue",
                       colour = "white") +
        labs(
          x = "Age (Years)",
          y = "Number of Participants"
        ) +
        theme_minimal()
    })
    
    # sex distribution
    output$sex_distribution_plot <- renderPlot({
      ggplot(data = dig_data(),
             mapping = aes(x = Sex, fill = Sex)) +
        geom_bar() +
        labs(
          x = "Sex",
          y = "Number of Participants"
        ) +
        scale_fill_manual(values = c(
          "Male" = "lightblue",
          "Female" = "lightpink"
        )) + 
        theme_minimal()
    })
    
    output$clinical_charcteristics_plot <- renderPlot({
      
      clinical_variables <- c("BMI", "KLEVEL", "CREAT", "DIABP", "SYSBP")
      
      clinical_data <- dig_data() %>%
        select(clinical_variables) %>%
        pivot_longer(
          cols = everything(),
          names_to = "Characteristic",
          values_to = "Value"
        )
      
      ggplot(clinical_data,
             aes(x = Value)) +
        geom_histogram(
          bins = 25,
          fill = "royalblue",
          colour = "white"
        ) +
        facet_wrap(
          ~ Characteristic,
          scales = "free",
          ncol = 2
        ) +
        labs(
          x = "Measurement",
          y = "Number of Participants"
        ) +
        theme_minimal()
    })
    
    # ----------------------------
    # TREATMENT COMPARISON
    # ----------------------------
    
    output$age_group_plot <- renderPlot({
      
      ggplot(data = dig_data(),
             mapping = aes(x = Treatment, y = AGE, fill = Treatment)) +
        geom_boxplot(alpha = 0.4) +
        scale_fill_manual(values = c(
          "Placebo" = "green",
          "Digoxin" = "purple"
        )) +
        labs(
          x = "Treatment Group",
          y = "Age (Years)") +
        theme_minimal()
    })
    
    output$clinical_group_plot <- renderPlot({
      
      clinical_variables <- c("BMI", "KLEVEL", "CREAT", "DIABP", "SYSBP")
      
      clinical_data <- dig_data() %>%
        select(Treatment, clinical_variables) %>%
        pivot_longer(
          cols = -Treatment,
          names_to = "Characteristic",
          values_to = "Value"
        )
      
      ggplot(data = clinical_data,
             mapping = aes(x = Treatment, y = Value, fill = Treatment)) +
        geom_boxplot(alpha = 0.4, na.rm = TRUE) +
        facet_wrap(
          ~ Characteristic,
          scales = "free",
          ncol = 2
        ) +
        scale_fill_manual(
          values = c(
            "Placebo" = "green",
            "Digoxin" = "purple"
          )
        ) +
        labs(
          x = "Treatment Group",
          y = "Measurement"
        ) +
        theme_minimal()
    })
    
    # ----------------------------
    # OUTCOME AND ANALYSIS
    # ----------------------------
    
    output$primary_outcome_plot <- renderPlot({
      
      ggplot(data = dig_data(),
             mapping = aes(x = Treatment, fill = DWHF)) +
        geom_bar(position = "fill", na.rm = TRUE) +
        scale_fill_manual(values = c(
          "No" = "slateblue",
          "Yes" = "cadetblue"
        )) +
        labs(
          x = "Treatment Group",
          y = "Proportion of Participants",
          fill = "DWHF"
        ) +
        theme_minimal()
    })
    
    output$secondary_outcomes_plot <- renderPlot({
      
      secondary_variables <- c("DEATH", "HOSP", "CVD")
      
      secondary_data <- dig_data() %>%
        select(Treatment, secondary_variables) %>%
        pivot_longer(
          cols = -Treatment,
          names_to = "Outcome",
          values_to = "Value"
        ) %>%
        filter(!is.na(Value))
      
      ggplot(data = secondary_data,
             mapping = aes(x = Treatment, fill = factor(Value))) +
        geom_bar(position = "fill") +
        facet_wrap(~ Outcome) +
        scale_fill_manual(
          values = c(
            "0" = "slateblue",
            "1" = "cadetblue"
          ), 
          labels = c("No", "Yes")
        ) +
        labs(x = "Treatment Group",
             y = "Proportion of Participants",
             fill = "Outcome") +
        theme_minimal()
    })
}