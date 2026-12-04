
library(ggplot2)

server <- function(input, output, session) {
  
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
      Partipants = n(),
      Mean_Age = round(mean(AGE, na.rm = TRUE), 2),
      SD_AGE = round(sd(AGE, na.rm = TRUE), 2),
      MEAN_BMI = round(mean(BMI, na.rm = TRUE), 2),
      SD_BMI = round(sd(BMI, na.rm = TRUE), 2),
      MEAN_KLEVEL = round(mean(KLEVEL, na.rm = TRUE), 2),
      SD_KLEVEL = round(sd(KLEVEL, na.rm = TRUE), 2),
      MEAN_CREAT = round(mean(CREAT, na.rm = TRUE), 2),
      SD_CREAT = round(sd(CREAT, na.rm = TRUE), 2),
    )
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
}