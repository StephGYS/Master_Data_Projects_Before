# PATIENT HEALTH DATA ANALYSIS USING R

## Association Between Age, Systolic Blood Pressure, and Cholesterol Levels: A Statistical Analysis Using R

**Field:** Biostatistics  
**Software:** R 4.6.1 and RStudio  
**Study design:** Exploratory quantitative analysis using simulated patient data  
**Sample size:** 10 observations

---

# 1. Abstract

### Background
Age is an important demographic variable in health research. Understanding its association with clinical measurements such as systolic blood pressure and cholesterol can help researchers investigate patterns in patient health data.

### Objective
This project investigates the association between patient age and two clinical measurements: systolic blood pressure and cholesterol levels, using descriptive statistics, correlation analysis, and simple linear regression in R.

### Methods
A simulated dataset containing 10 patient observations was analyzed using R. Descriptive statistics were calculated, and two simple linear regression models were developed. Regression diagnostics, sensitivity analysis, confidence intervals, and hypothesis testing were used to evaluate the statistical findings.

### Results
The first regression model identified a positive association between age and systolic blood pressure, with a regression coefficient of 0.794 and an R-squared of 0.9968 (p = 2.82 × 10⁻¹¹).

The second regression model identified a positive association between age and cholesterol, with a regression coefficient of 1.299 and an R-squared of 0.986 (p = 1.07 × 10⁻⁸).

### Conclusion
Both regression models demonstrated strong positive linear associations in the simulated dataset. However, because the dataset contains only 10 simulated observations, these findings cannot be generalized to real patient populations.

**Keywords:** Biostatistics, R programming, linear regression, blood pressure, cholesterol, hypothesis testing, confidence intervals.

---

# 2. Introduction

Statistical analysis plays an important role in medical research and public health. Researchers use statistical methods to investigate relationships between demographic characteristics and clinical measurements.

Age is one of the variables frequently investigated in health research because it may be associated with different physiological characteristics.

This project focuses on two clinical measurements:

- Systolic blood pressure (SBP).
- Total cholesterol levels.

Using R programming, this study explores the relationship between age and these two measurements through descriptive and inferential statistical methods.

The project also demonstrates how statistical models can be evaluated through regression diagnostics and sensitivity analysis.

# 3. Research Objectives

### 3.1 General objective

To investigate the statistical association between patient age, systolic blood pressure, and cholesterol levels using R.

### 3.2 Specific objectives

1. Explore the structure and characteristics of a simulated patient dataset.
2. Calculate descriptive statistics for the selected clinical variables.
3. Investigate the correlation between age and systolic blood pressure.
4. Develop a linear regression model to estimate the relationship between age and systolic blood pressure.
5. Investigate the association between age and cholesterol levels.
6. Evaluate regression model performance and assumptions.
7. Conduct hypothesis testing and calculate confidence intervals.
8. Interpret and communicate the statistical findings.

# 4. Research Questions and Hypotheses

This project investigates two primary research questions.

### Research Question 1

Is patient age statistically associated with systolic blood pressure?

The hypotheses are:

- H₀: β₁ = 0. The population linear regression slope is zero.
- H₁: β₁ ≠ 0. The population linear regression slope is nonzero.

### Research Question 2

Is patient age statistically associated with cholesterol levels?

The hypotheses are:

- H₀: β₁ = 0. The population linear regression slope is zero.
- H₁: β₁ ≠ 0. The population linear regression slope is nonzero.

For both primary analyses, the significance level is:

α = 0.05.

# 5. Dataset and Methodology

### 5.1 Dataset description

The dataset was created for educational and statistical learning purposes.

It contains 10 simulated patient observations and six variables.

| Variable | Description | Type |
|---|---|---|
| patient_id | Unique patient identifier | Categorical |
| age | Patient age in years | Numerical |
| gender | Patient gender category | Categorical |
| systolic_bp | Systolic blood pressure (mmHg) | Numerical |
| diastolic_bp | Diastolic blood pressure (mmHg) | Numerical |
| cholesterol | Total cholesterol (mg/dL) | Numerical |

The dataset does not contain real patient medical records.

### 5.2 Statistical methodology

The following methods were used:

**Descriptive statistics**
- Mean
- Median
- Minimum
- Maximum
- Standard deviation

**Correlation analysis**

Pearson correlation was used to investigate the linear association between age and systolic blood pressure.

**Linear regression**

Two simple linear regression models were developed:

Model 1:

Systolic BP = β₀ + β₁(Age) + ε

Model 2:

Cholesterol = β₀ + β₁(Age) + ε

**Regression evaluation**

The following measures were examined:
- Regression coefficients
- Standard errors
- t-statistics
- p-values
- R-squared
- Adjusted R-squared
- Residual standard error

**Additional statistical procedures**
- Regression diagnostic plots
- Cook's distance
- Sensitivity analysis
- 95% confidence intervals
- Hypothesis testing

# 6. Results

## 6.1 Descriptive statistics

The initial analysis examined the distribution of patient age and clinical measurements.

The observed age range was 25 to 75 years.

The mean age was 51.7 years, while the median age was 52.5 years.

The standard deviation of age was approximately 16.4 years.

The average blood pressure measurements were:

- Mean systolic blood pressure: 135.5 mmHg.
- Mean diastolic blood pressure: 85.1 mmHg.

These statistics provide an initial description of the simulated dataset.

## 6.2 Correlation analysis

Pearson correlation was used to investigate the relationship between age and systolic blood pressure.

The calculated correlation coefficient was:

r = 0.9984057

This indicates a very strong positive linear correlation in the simulated sample.

The result suggests that older observations tend to have higher systolic blood pressure measurements.

However, correlation alone does not establish causation.

## 6.3 Regression Analysis 1: Age and Systolic Blood Pressure

The first linear regression model was:

Systolic BP = β₀ + β₁(Age) + ε

The estimated regression equation was:

Systolic BP = 94.45147 + 0.79398(Age)

### Regression results

| Measurement | Result |
|---|---:|
| Intercept | 94.45147 |
| Age coefficient | 0.79398 |
| Standard error | 0.01587 |
| t-statistic | 50.03 |
| p-value | 2.82 × 10⁻¹¹ |
| R-squared | 0.996814 |
| Adjusted R-squared | 0.9964 |
| Residual standard error | 0.7807 |

### Interpretation

The estimated age coefficient was 0.79398.

This indicates that each additional year of age was associated with an estimated increase of approximately 0.794 mmHg in systolic blood pressure in the simulated dataset.

The R-squared value of 0.996814 indicates that approximately 99.68% of the observed variation in systolic blood pressure was explained by age in this fitted sample.

### Confidence interval

The 95% confidence interval for the age coefficient was:

0.7573791 to 0.8305718.

The interval excludes zero, consistent with the statistically significant regression result.

### Hypothesis testing

The p-value was smaller than the significance level of 0.05.

Therefore, the null hypothesis was rejected.

There was strong statistical evidence of a nonzero linear association between age and systolic blood pressure in the simulated dataset.

## 6.4 Regression Analysis 2: Age and Cholesterol

The second linear regression model investigated the association between age and cholesterol.

The estimated regression equation was:

Cholesterol = 138.85687 + 1.29871(Age)

### Regression results

| Measurement | Result |
|---|---:|
| Intercept | 138.85687 |
| Age coefficient | 1.29871 |
| Standard error | 0.05481 |
| t-statistic | 23.69 |
| Two-sided p-value | 1.07 × 10⁻⁸ |
| R-squared | 0.986 |
| Adjusted R-squared | 0.9842 |
| Residual standard error | 2.696 |

### Interpretation

The estimated age coefficient was 1.29871.

This indicates that each additional year of age was associated with an estimated increase of approximately 1.30 mg/dL in cholesterol levels in the simulated dataset.

The R-squared value of 0.986 indicates that approximately 98.6% of the observed variation in cholesterol was explained by age in the fitted sample.

### Hypothesis testing

The two-sided p-value was approximately 1.07 × 10⁻⁸.

Since this value was below 0.05, the null hypothesis was rejected.

There was strong statistical evidence of a nonzero linear association between age and cholesterol in the simulated dataset.

A supplementary directional calculation also produced a one-sided p-value of approximately 5.35 × 10⁻⁹ for the positive-slope hypothesis. The two-sided test remains the primary reported test in this analysis.

# 7. Regression Diagnostics

Regression diagnostics were performed to evaluate the behavior of the residuals and identify potentially influential observations.

Four diagnostic plots were generated:

1. Residuals vs. Fitted.
2. Normal Q-Q.
3. Scale-Location.
4. Residuals vs. Leverage.

Cook's distance was also calculated to identify observations that might have a substantial influence on the regression estimates.

Two observations, P001 and P010, exceeded the screening threshold of 4/n = 0.4.

These observations were investigated further rather than automatically removed.

# 8. Sensitivity Analysis

A sensitivity analysis was performed to investigate whether the two potentially influential observations substantially affected the age and systolic blood pressure regression model.

The original model was compared with a temporary model excluding P001 and P010.

| Measurement | Original model | Sensitivity model |
|---|---:|---:|
| Age coefficient | 0.79398 | 0.79061 |
| R-squared | 0.996814 | 0.995873 |
| Number of observations | 10 | 8 |

### Interpretation

The regression coefficient changed only slightly, from approximately 0.794 to 0.791.

The R-squared value also decreased slightly, from approximately 99.68% to 99.59%.

These results suggest that the estimated positive association between age and systolic blood pressure was relatively stable under this particular sensitivity analysis.

The original observations were retained because no verified data-entry or measurement errors had been established.

# 9. Discussion

The two regression analyses demonstrated strong positive linear associations between age and the selected clinical measurements.

The first model indicated a positive association between age and systolic blood pressure, while the second model demonstrated a positive association between age and cholesterol.

Both models produced high R-squared values and statistically significant regression coefficients.

The sensitivity analysis also demonstrated that the estimated systolic blood pressure regression coefficient changed very little when two potentially influential observations were temporarily excluded.

These findings demonstrate how regression analysis can be used to investigate relationships between demographic and clinical variables.

Nevertheless, the results must be interpreted cautiously.

The dataset was simulated and contained only 10 observations. Consequently, the high R-squared values may reflect the way the educational dataset was constructed rather than relationships that would necessarily occur in real clinical populations.

Furthermore, regression analysis alone cannot establish causation.

# 10. Limitations

Several limitations should be considered.

**1. Small sample size**

The dataset contained only 10 observations. This limits the reliability and generalizability of population-level conclusions.

**2. Simulated data**

The observations were artificially created for educational purposes and do not represent actual patients.

**3. Limited number of predictors**

The regression models investigated age as the sole predictor. Other potentially relevant variables, such as gender and additional clinical characteristics, were not included.

**4. Potential model assumption issues**

Although diagnostic plots were generated, a sample of 10 observations provides limited information for evaluating regression assumptions reliably.

**5. No causal inference**

The observed associations do not demonstrate that age causes changes in blood pressure or cholesterol.

Future research should use larger, real-world clinical datasets and consider additional explanatory variables.

# 11. Conclusion

This project demonstrated the application of R programming and statistical methods to simulated patient health data.

Descriptive statistics, correlation analysis, simple linear regression, diagnostic procedures, sensitivity analysis, confidence intervals, and hypothesis testing were successfully implemented.

Both regression models demonstrated strong positive linear associations between age and the selected clinical measurements in the simulated dataset.

The project provided practical experience in statistical programming, model interpretation, and scientific reporting.

Overall, this analysis demonstrates the importance of combining statistical computation with appropriate interpretation and critical evaluation when conducting biostatistical research.

# 12. Technical Tools and Reproducibility

The analysis was performed using:

- R version 4.6.1.
- RStudio.
- ggplot2.
- Base R statistical functions.

The project generated the following research outputs:

- R analysis script (`analysis.R`).
- Simulated patient dataset.
- Regression visualization (`Age_vs_Systolic_BP.png`).
- Regression results (`Regression_Results.csv`).
- Scientific research report.

The R script and dataset should be retained together to allow the analysis to be reproduced.

---

**End of Research Report**

