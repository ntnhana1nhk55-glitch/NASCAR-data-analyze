# ==============================================================================
# Exercise 1: Chi-square tests for Independence
# Objective: Analyze association between political party and survey questions
# ==============================================================================

# 1. Load libraries
if (!require("readxl")) install.packages("readxl")
if (!require("vcd")) install.packages("vcd")

library(readxl)
library(vcd)

# 2. Load data
data_path <- "data/data_modified.xlsx"
df <- read_excel(data_path)

# Check data structure
# str(df)

# 3. Create cross-tabulation tables
# Columns: Party, 'Pay Cut?', 'Lobbyists?', 'Term Limits?'
table_paycut <- table(df$Party, df$`Pay Cut?`)
table_lobbylists <- table(df$Party, df$`Lobbyists?`)
table_termlimits <- table(df$Party, df$`Term Limits?`)

# 4. Conduct Chi-square tests
# Null Hypothesis (H0): Factors are independent (no association)
# Alt Hypothesis (H1): Factors are dependent (significant association)

cat("
--- Chi-square Test for Pay Cut ---
")
print(chisq.test(table_paycut))
print(assocstats(table_paycut))

cat("
--- Chi-square Test for Lobbyists ---
")
print(chisq.test(table_lobbylists))
print(assocstats(table_lobbylists))

cat("
--- Chi-square Test for Term Limits ---
")
print(chisq.test(table_termlimits))
print(assocstats(table_termlimits))

# Note: Cramer's V (from assocstats) indicates the strength of the association.
