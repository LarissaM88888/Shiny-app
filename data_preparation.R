
# data preparation for the R Shiny app

library(dplyr)
library(tidyr)

dig <- data %>%
  mutate(Treatment = factor(TRTMT, levels = c(0, 1), labels = c("Placebo", "Digoxin")),
         Sex = factor(SEX, levels = c(1, 2), labels = c("Male", "Female")),
         DWHF = factor(DWHF, levels = c(0, 1), labels = c("No", "Yes"))
         )