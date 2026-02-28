# ==============================================================================
# Exercise 2: NASCAR Winnings Regression Analysis
# Objective: Model 'Winnings ($)' as a function of race performance metrics
# ==============================================================================

# 1. Load libraries
if (!require("readxl")) install.packages("readxl")
if (!require("car")) install.packages("car")
if (!require("lmtest")) install.packages("lmtest")
if (!require("tseries")) install.packages("tseries") # for jarque.bera.test

library(readxl)
library(car)
library(lmtest)
library(tseries)

# 2. Load data
nascar_path <- "data/NASCAR.xlsx"
nascar <- read_excel(nascar_path)

# 3. Model 1: Single Predictor Tests
# Testing the best single predictor of winning
model_poles <- lm(`Winnings ($)` ~ Poles, data = nascar)
model_wins <- lm(`Winnings ($)` ~ Wins, data = nascar)
model_top5 <- lm(`Winnings ($)` ~ `Top 5`, data = nascar)
model_top10 <- lm(`Winnings ($)` ~ `Top 10`, data = nascar)

cat("
--- Summary of Single Predictor Models ---
")
print(summary(model_poles))
print(summary(model_wins))
print(summary(model_top5))
print(summary(model_top10))

# 4. Model 2: Multiple Regression (Basic)
model_multi1 <- lm(`Winnings ($)` ~ Poles + Wins + `Top 5` + `Top 10`, data = nascar)
cat("
--- Multiple Regression (Poles + Wins + Top 5 + Top 10) ---
")
print(summary(model_multi1))
print(vif(model_multi1)) # Multicollinearity test

# 5. Model 3: Refined Multiple Regression
# Using 'Top 2-5' and 'Top 6-10' as predictors
model_multi2 <- lm(`Winnings ($)` ~ Poles + Wins + `Top 2-5` + `Top 6-10`, data = nascar)
cat("
--- Refined Multiple Regression (Poles + Wins + Top 2-5 + Top 6-10) ---
")
print(summary(model_multi2))
print(vif(model_multi2))

# 6. Model 4: Model with Points
model_multi3 <- lm(`Winnings ($)` ~ Poles + Points + Wins + `Top 2-5` + `Top 6-10`, data = nascar)
cat("
--- Regression with Points included ---
")
print(summary(model_multi3))

# 7. Model 5: Log-Interactions Model (as per original script)
# Trying to fix issues with RESET test (p-values often low)
model_log_interact <- lm(log(`Winnings ($)`) ~ Poles + Points + Wins + `Top 2-5` + `Top 6-10` +
                            Wins:`Top 2-5` + Wins:`Top 6-10` + Points:Wins + Poles:Wins, data = nascar)
cat("
--- Log-Interactions Model Summary ---
")
print(summary(model_log_interact))

# 8. Diagnostic Tests (Applying to Model Multi 2 as an example)
cat("
--- Diagnostic Tests for Model 2 ---
")

# Heteroscedasticity: Breusch-Pagan and White test
print(bptest(model_multi2))
white_test2 <- bptest(model_multi2, ~ fitted(model_multi2) + I(fitted(model_multi2)^2))
print(white_test2)

# Normality: Shapiro-Wilk and Jarque-Bera
print(shapiro.test(residuals(model_multi2)))
print(jarque.bera.test(residuals(model_multi2)))

# Omitted variables: RESET test
print(resettest(model_multi2, power = 2:3, type = "fitted"))
print(resettest(model_log_interact, power = 2:3, type = "fitted"))

# 9. Reduced Model comparison
model_reduced <- lm(`Winnings ($)` ~ Wins + `Top 2-5` + `Top 6-10`, data = nascar)
anova_result <- anova(model_reduced, model_multi2)
cat("
--- ANOVA: Full vs Reduced (dropping Poles) ---
")
print(anova_result)
