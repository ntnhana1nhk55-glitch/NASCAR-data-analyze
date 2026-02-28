# Main script to run the entire project analysis

cat("Starting Midterm Project Analysis...
")

# Run Exercise 1
cat("
--- Running Exercise 1: Chi-square Tests ---
")
source("R/01_chi_square_tests.R")

# Run Exercise 2
cat("
--- Running Exercise 2: NASCAR Regression Analysis ---
")
source("R/02_nascar_regression.R")

cat("
Analysis Complete. Please check the 'docs/' folder for the final report.
")
