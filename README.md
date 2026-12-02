
# DIG Trial Explorer

# Interactive Clinical Data Exploration Dashboard

**HDS5105 – Assignment 5 Group Shiny Application**

MSc Genomics and Data Science  
University of Galway, 2026

## Project Overview

The DIG Trial Explorer is an interactive Shiny application developed to explore data from the Digitalis Investigation Group (DIG) Trial, which investigated the effects of digoxin on clinical outcomes in patients with heart failure.

The application provides an accessible platform for exploring patient demographics, clinical characteristics and treatment outcomes through interactive visualisations, filters and statistical summaries.

The dataset comprises 6,800 patients

- Digoxin group: 3,397 patients
- Placebo group: 3,403 patients

## Objectives

- Explore the demographic characteristics of the study population.
- Visualize relationships between clinical variables.
- Compare clinical characteristics across patient groups.
- Explore treatment outcomes among digoxin and placebo recipients.
- Provide interactive filters and downloadable data summaries.
- Communicate clinical data in an accessible manner to non technical users.

## Application Features

- Real time interactive patient filtering.
- Dynamic population summary statistics.
- Age distribution histograms.
- Clinical measurement boxplots.
- Interactive visualisations.
- Clinical outcome percentage bar charts.
- Clinical outcome summary tables.
- Downloadable CSV summaries.
- Reset All Filters functionality.

## Application Navigation

## About the Study

Provides background information about the DIG Trial, application objectives and guidance on using the dashboard.

## Population Overview

Displays the number of selected patients, mean age, treatment group composition and age distribution.

## Clinical Characteristics

Allows users to explore body mass index, serum potassium, serum creatinine, systolic blood pressure and diastolic blood pressure.

Clinical measurements can be compared by treatment group, sex and hypertension status.

## Treatment and Outcomes

Allows users to explore and compare:

- Mortality
- Hospitalization
- Cardiovascular hospitalization
- Worsening heart failure hospitalization
- Digoxin toxicity hospitalization

Results are presented through visualizations and summary tables containing patient counts and percentages.

## User Centered Design

The application adopts a user-centered design approach, incorporating intuitive controls, consistent navigation and informative visualisations.

Patient filters update analytical outputs in real time, allowing users to immediately observe the impact of individual selections.

The application is designed to facilitate clinical data exploration without requiring programming knowledge.

## Technologies Used

- R
- RStudio
- Shiny
- tidyverse
- dplyr
- ggplot2
- plotly
- scales
- HTML and CSS
- Git and GitHub

## Project Structure

 File or directory | Description 
 data/ DIG Trial dataset and supporting documentation 
 ui.R - User interface, layout, styling and interactive controls 
 server.R - Data processing, reactive functions and visualizations 
 README.md - Project documentation 

## Running the Application Locally

Clone the GitHub repository and open the project in RStudio.

Install the required R packages:

```r
install.packages(c(
  "shiny",
  "tidyverse",
  "plotly",
  "scales"
))
```

#Launch the application:
open ui.R or server.R and click Run App.

## Live Application

The DIG Trial Explorer is deployed on shinyapps.io and can be accessed using the link below:

(https://dorothy-aseru25.shinyapps.io/dig-trial-explorer/)

The application is accessible through a web browser without requiring R or RStudio installation.


## Collaboration

This application was developed collaboratively using Git and GitHub for version control.

### Dorothy Aseru

- User interface development
- Application layout and navigation
- Interactive filter design
- Visual styling
- Project documentation
- Application testing and integration

### Haziq ABdullah Ahmad Afiq 

- Server-side development
- Data preparation and transformation
- Reactive data processing
- Statistical summaries
- Clinical data visualizations
- Application testing and integration

Both group members contributed to application development, refinement and testing.

## Interpretation and Limitations

The application is intended for educational and exploratory data analysis purposes.

The displayed results are descriptive and do not independently establish statistical significance, causal relationships or clinical treatment recommendations.

Clinical outcome percentages are calculated within the selected comparison groups using available non-missing observations.

## Acknowledgements

This application was developed as part of the HDS5105 module at the University of Galway.

We acknowledge the Digitalis Investigation Group for the original clinical trial and the module teaching team for providing the dataset and supporting learning materials.
