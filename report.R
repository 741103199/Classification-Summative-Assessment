# Install packages if needed
required_packages <- c("tidyverse", "rmarkdown")

installed <- rownames(installed.packages())
for (p in required_packages) {
  if (!(p %in% installed)) {
    install.packages(p)
  }
}

# Load packages
library(tidyverse)
library(rmarkdown)

# Set working directory (optional but safer)
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))

# Read data
data <- read.csv("hotels.csv")

# Run the report
rmarkdown::render("Classification Summative Assessment.Rmd")

