
library(ggplot2)

server <- function(input, output, session) {
  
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
}