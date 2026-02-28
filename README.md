# Statistical Analysis of Policy Preferences and Financial Determinants of NASCAR Success

**Midterm Group Project | National Economics University (NEU)**

This repository contains a comprehensive statistical study focused on two primary areas: analyzing political party influence on legislative opinions and developing predictive models for NASCAR driver earnings.

## Contributors
*   **Anh Chi**
*   **Kien**
*   **Nhan**

## Project Structure

```text
Midterm/
├── archive/           # Original source files and backups (.zip)
├── data/              # Cleaned Excel datasets (.xlsx)
├── docs/              # Final Academic Report (Report)
├── R/                 # Structured R scripts for data analysis
│   ├── 01_chi_square_tests.R   # Hypothesis testing for policy opinions
│   └── 02_nascar_regression.R  # Econometric modeling for NASCAR earnings
├── main.R             # Master execution script
└── README.md          # Project documentation
```

## How to Use

1. **Requirements:** Ensure you have **R** installed along with the following packages: `readxl`, `car`, `lmtest`, `vcd`, `tseries`.
2. **Execution:** 
   - Set the working directory to the project root.
   - Run `source("main.R")` to execute the full analytical pipeline.
   - Analysis results and diagnostic plots will be generated in the R console.

## Key Findings & Conclusions

### 1. Sociopolitical Analysis: Policy Independence Testing
- **Core Result:** Chi-square tests of independence confirmed that support for **Pay Cuts, Lobbyist Restrictions, and Term Limits** is not independent of political affiliation.
- **Interpretation:** Statistically significant differences exist between Republican and Democratic stances, with **Cramer's V** indicating the magnitude of these party-line divisions.

### 2. Econometric Modeling: NASCAR Earnings Performance
- **Primary Determinants:** Analysis identified **'Wins'** and **'Points'** as the most significant predictors of total financial winnings.
- **Model Evolution & Diagnostics:**
    - **Multicollinearity:** Addressed by restructuring performance variables (Top 2-5, Top 6-10) to reduce VIF levels.
    - **Functional Form Correction:** Initial linear models were rejected by the **RESET test**, indicating non-linear dynamics in earnings.
    - **Optimized Model:** A **Log-Log/Interaction framework** was adopted. This final model successfully corrected for heteroscedasticity and provided a more robust fit for the financial data distribution.
- **Strategic Insight:** Success in professional racing (Wins) generates exponential financial returns, whereas consistency (Top 10 finishes) provides a stable baseline for driver revenue.

## Academic Context
This project was developed as part of the **Applied Statistics in Finance** course at **National Economics University (NEU)**. For a detailed breakdown of the coefficients, p-values, and comprehensive interpretations, please refer to the final report in the `docs/` folder.
