library(ggplot2)
data <- read.csv("DIG-1.csv")

server <- function(input, output, session) {
  
  # treatment group distribution
  data$TRTMT <- factor(data$TRTMT, levels = c(0, 1), labels = c("Placebo", "Treatment"))
  ggplot(data = data,
         mapping = aes(x = TRTMT, fill = TRTMT)) +
    geom_bar(alpha = 0.4) + 
    labs(title = "Treatment Group Distribution",
         fill = "Treatment Group",
         x = "Treatment Group",
         y = "Number of Patients") +
    theme_minimal()
  
}