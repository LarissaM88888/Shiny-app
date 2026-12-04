# testing the app to see does 'Run App' work in a different script

library(shiny)
library(bslib)
library(ggplot2)
library(dplyr)
library(tidyr)
# --------------------------------
# USER INTERFACE
# --------------------------------

ui <- fluidPage(
  
  # Dashboard styling
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly",
  heading_font = font_google("Roboto"),
    primary = "#183153",
    secondary = "#238A8D",
    success = "#238A8D",
    bg = "#F4F6F9",
    fg = "#263238",
    base_font = font_google("Roboto")
  ),
  
  
  # App title
  div(
    style = "padding: 20px 0 25px 0;",
    h1(
      "DIG Trial Data Dashboard",
      style = "font-weight: 700; color: #183153;"
    ),
    p(
      "Clinical Trial Data | Participant Characteristics | Treatment Outcomes",
      style = "color: #64748b; font-size: 15px;"
    )
  ),
  
  # Sidebar and main panel
  sidebarLayout(
    
    # SIDEBAR
    sidebarPanel(
      
      h3("Dashboard Controls"),
      
      p("Use the navigation tabs to explore the DIG Trial dataset."),
      
      hr(),
      
      h4("Filters"),
      
      selectInput(
        "treatment_filter",
        "Treatment Group",
        choices = c(
          "All Groups",
          "Placebo",
          "Digoxin"
        ),
        selected = "All Groups"
      ),
      
      selectInput(
        "sex_filter",
        "Sex",
        choices = c(
          "All",
          "Male",
          "Female"
        ),
        selected = "All"
      ) 
    ),
    
    # MAIN DASHBOARD
    mainPanel(
      
      tabsetPanel(
        
        # ----------------------------
        # OVERVIEW
        # ----------------------------
        
        tabPanel(
          "Overview",
          
          h2("Welcome to the DIG Trial Dashboard"),
          
          p("Explore the DIG Trial dataset using interactive visualisations and summaries."),
          
          br(),
          
          # Summary cards
          fluidRow(
            
            column(
              4,
              wellPanel(
                h4("Trial Participants"),
                h2("6,800"),
                p("Total participants enrolled in the trial.")
              )
            ),
            
            column(
              4,
              wellPanel(
                h4("Treatment Groups"),
                h2("2"),
                p("Digoxin and placebo groups.")
              )
            ),
            
            column(
              4,
              wellPanel(
                h4("Primary Outcome"),
                h2("DWHF"),
                p("Death or hospitalisation due to heart failure.")
              )
            )
          ),
          
          br(),
          
          # About the trial
          h3("About the DIG Trial"),
          
          p("The DIG Trial examined the effect of digoxin in patients with heart failure."),
          
          p("This dashboard explores participant demographics, baseline clinical characteristics, treatment group differences and clinical outcomes."),
          
          br(),
          
          # Treatment distribution
          h3("Treatment Group Distribution"),
          
          p("Explore how participants were allocated between the digoxin treatment and placebo groups."),
          
          wellPanel(
            h4("Treatment Allocation"),
            
            plotOutput("treatment_distribution_plot", height = "300px"),
            
            fluidRow(
              column(
                6,
                h4("Placebo"),
                h3("3,403"),
                p("50.04% of participants")
              ),
              
              column(
                6,
                h4("Digoxin"),
                h3("3,397"),
                p("49.96% of participants")
              )
            ),
            
            p("The two treatment groups contain approximately equal numbers of participants.")
          )
        ),
        
        # ----------------------------
        # DATA OVERVIEW
        # ----------------------------
        
        tabPanel(
          "Data overview",
          
          h2("DIG Trial Dataset"),
          
          p("Explore the structure and characteristics of the trial dataset."),
          
          br(),
          
          # Dataset information
          h3("Dataset Information"),
          
          fluidRow(
            column(
              6,
              wellPanel(
                h4("Number or Participants"),
                h2("6,800"),
                p("Total participant records in the dataset.")
              )
            ),
            column(
              6,
              wellPanel(
                h4("Number of Variables"),
                h2("72"),
                p("Variables containing demographic and clinical information.")
              )
            )
          ),
          br(),
          
          # Dataset summary
          h3("Dataset Summary"),
          
          p("Descriptive statistics provide an overview of the variables included in the dataset."),
          
          tableOutput("summary_table"),
          
          br(),
          
          # Dataset structure
          h3("Dataset Structure"),
          
          p("The datset contains demographic information, baseline clinical
        measurements, treatment allocation and recored clinical outcomes."),
          
          tableOutput("structure_table"),
          
          br(),
          
          # Participant data
          h3("Participant Data"),
          
          p("View individual participant records from the DIG Trial dataset."),
          
          tableOutput("data_table")
        ),
        
        # ----------------------------
        # PARTICIPANT CHARACTERISTICS
        # ----------------------------
        
        tabPanel(
          "Participant Characteristics",
          h2("Participant Characteristics"),
          
          p("Explore the demographic and clinical characteristics of particpants
      in the DIG Trial."),
          
          br(),
          
          #Demographic characteristics
          h3("Demogaphic Characteristics"),
          p("This section explores the age and sex distribution of the trial 
              participants."),
          fluidRow(
            column(
              6,
              wellPanel(
                h4("Age Distribution"),
                plotOutput("age_distribution_plot", height = "300px")
              )
            ),
            column(
              6,
              wellPanel(
                h4("Sex Distribution"),
                plotOutput("sex_distribution_plot", height="300px")
              )
            )
          ),
          br(),
          
          #Clinical characteristics
          h3("Clinical Characteristics"),
          
          p("Explore baseline clinical measurements recorded for participants at the 
          begininning of the trial"),
          
          wellPanel(
            h4("Baseline Clinical Characteristics"),
            plotOutput("clinical_charcteristics_plot", height = "350px")
          )
        ),
        
        # ----------------------------
        # TREATMENT COMPARISON
        # ----------------------------
        
        tabPanel(
          "Treatment Comparison",
          
          h2("Treatment Group Comparison"),
          
          p("Compare demographic and baseline clinical characteristics between
          particpants allocated to the digoxin and placebo groups."),
          
          br(),
          
          #Age comparison
          h3("Demographic Comparison"),
          
          p("Examine differenced in the age distribution of participants across
          two treatment groups."),
          
          wellPanel(
            h4("Age by Treatment Group"),
            plotOutput("age_group_plot", height = "350px")
          ),
          
          br(),
          
          h3("Clinical Comparisons"),
          
          p("Explore differences in baseline clinical measurements between the digoxin
            and placebo groups."),
          
          wellPanel(
            h4("Baseline Clinical Characteristics by Group"),
            plotOutput("clinical_group_plot", height ="400px")
          )
        ),
        
        # ----------------------------
        # OUTCOME AND ANALYSIS
        # ----------------------------
        
        tabPanel(
          "Outcome & Analysis",
          
          h2("Clinical Outcomes"),
          
          p("Explore clinical outcomes recorded during the DIG trial."),
          
          br(),
          
          h3("Primary Outcome"),
          
          p("The primary outcome examines death or hospitalisation due to worsening
          
          heart failure (DWHF)."),
          
          wellPanel(
            h4("Death or Hospitalisation Due to Heart Failure (DWHF) "),
            plotOutput("primary_outcome_plot", height ="350px")
          ),
          
          br(),
          
          h3("Secondary Outcomes"),
          
          p("Explore other clinical outcomes recorded during the trial, including
          hospitalisations for cardiovascular conditions."),
          
          wellPanel(
            h4("Secondary Clinical Outcomes"),
            plotOutput("secondary_outcomes_plot", height = "400px")
          )
        )
      )
    )
  )
)

# --------------------------------
# SERVER
# --------------------------------

source("server.R")

# --------------------------------
# RUN SHINY APP
# --------------------------------

shinyApp(ui = ui, server = server)
