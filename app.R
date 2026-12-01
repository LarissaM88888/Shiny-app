
library(shiny)

# --------------------------------
# USER INTERFACE
# --------------------------------

ui <- fluidPage(
  # Dashboard styling
  tags$head(
    tags$style(HTML("
    
      body {
        background-color: #ffffff;
        font-family: Arial, sans-serif;
      }
      
      .container-fluid {
        padding: 20px;
      }
      
      h1 {
        font-weight: bold;
        margin-bottom: 25px;
      }
      
      h2 {
        font-weight: 600;
      }
      
      h3 {
        font-weight: 600;
        margin-top: 25px;
      }
      
      .well {
        background-color: #f5f5f5;
        border: 1px solid #dddddd;
        border-radius: 5px;
        box-shadow: none;
      }
      
      .sidebarPanel {
        background-color: #f5f5f5;
      }
      
      .nav-tabs {
        margin-bottom: 20px;
      }
      
      .nav-tabs > li > a {
        font-size: 14px;
      }
      
      .summary-card {
        min-height: 170px;
        text-align: left;
        padding: 15px;
      }
      
      .summary-card h2 {
        font-size: 30px;
        margin-top: 15px;
      }
      
      .section-description {
        color: #666666;
        margin-bottom: 20px;
      }
      
      .dataTables_wrapper {
        margin-top: 15px;
      }
      
    "))
  ),
  
  # App title
  titlePanel("DIG Trial Data Dashboard"),
  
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
        # OVERVIEW TAB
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
        # DATA OVERVIEW TAB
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
          #Participant Characteristics tab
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
                hr("Sex Distribution"),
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
              
            
            
      
            
          
         
          #Treatment comparison tab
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
          
            
           
          #Outcome and analysis tab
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

server <- function(input, output, session) {
  
  # Backend outputs will be connected here.
  
  
}


# --------------------------------
# RUN SHINY APP
# --------------------------------

shinyApp(ui = ui, server = server)