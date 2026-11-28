# ==========================================
# PROJECT 1: PATIENT HEALTH DATA ANALYSIS
# Author: Stephan Y Gnago
# Language: R
# ==========================================

# Project information

project_name <- "Patient Health Data Analysis"

research_field <- "Biostatistics"

print(project_name)

print(research_field)


# ==========================================
# STEP 2: CREATE PATIENT HEALTH DATASET
# ==========================================

# Create patient information

patient_id <- c(
  "P001", "P002", "P003", "P004", "P005",
  "P006", "P007", "P008", "P009", "P010"
)

age <- c(25, 32, 40, 45, 50, 55, 60, 65, 70, 75)

gender <- c(
  "Male", "Female", "Male", "Female", "Male",
  "Female", "Male", "Female", "Male", "Female"
)

systolic_bp <- c(115, 120, 125, 130, 135,
                 138, 142, 145, 150, 155)

diastolic_bp <- c(75, 78, 80, 82, 85,
                  86, 88, 90, 92, 95)

cholesterol <- c(170, 185, 190, 195, 205,
                 210, 215, 220, 230, 240)

# Combine all variables into one dataset

patient_data <- data.frame(
  patient_id,
  age,
  gender,
  systolic_bp,
  diastolic_bp,
  cholesterol
)

# Display the dataset

print(patient_data)
#View(patient_data)

#See the first six observations
head(patient_data)

#Understand the dataset structure
str(patient_data)

#Generate descriptive summaries
summary(patient_data)

#Count rows and columns
dim(patient_data)

#Display column names
colnames(patient_data)

# ==========================================
# STEP 4: DESCRIPTIVE STATISTICS
# ==========================================

# Calculate mean age
mean(patient_data$age)

# Calculate median age
median(patient_data$age)

# Calculate standard deviation
sd(patient_data$age)

# Find minimum age
min(patient_data$age)

# Find maximum age
max(patient_data$age)

# Calculate mean systolic blood pressure
mean(patient_data$systolic_bp)

# Calculate mean cholesterol
mean(patient_data$cholesterol)

# ==========================================
# STEP 5: BLOOD PRESSURE ANALYSIS
# ==========================================

# Mean systolic blood pressure
mean(patient_data$systolic_bp)

# Mean diastolic blood pressure
mean(patient_data$diastolic_bp)

# Minimum systolic blood pressure
min(patient_data$systolic_bp)

# Maximum systolic blood pressure
max(patient_data$systolic_bp)

# Standard deviation of systolic blood pressure
sd(patient_data$systolic_bp)

# ==========================================
# STEP 6: CORRELATION ANALYSIS
# ==========================================

# Calculate correlation between age and systolic BP

cor(
  patient_data$age,
  patient_data$systolic_bp,
  method = "pearson"
)

# ==========================================
# STEP 7: DATA VISUALIZATION
# ==========================================

# Create a scatterplot

plot(
  patient_data$age,
  patient_data$systolic_bp,
  main = "Age vs Systolic Blood Pressure",
  xlab = "Patient Age (Years)",
  ylab = "Systolic Blood Pressure (mmHg)",
  pch = 19
)

# Add a linear trend line

abline(
  lm(systolic_bp ~ age, data = patient_data)
)

# ==========================================
# STEP 8: SIMPLE LINEAR REGRESSION
# ==========================================

# Build the regression model

model <- lm(
  systolic_bp ~ age,
  data = patient_data
)

# Display regression results

summary(model)
#H₀: The population regression slope for age is zero.
#H₁: The population regression slope is not zero.
#Because the p-value is below 0.05, we have strong statistical evidence against the null hypothesis.

# Display regression coefficients

coef(model)

# Calculate R-squared

summary(model)$r.squared

# ==========================================
# STEP 9: REGRESSION DIAGNOSTICS
# ==========================================

# Generate four diagnostic plots

par(mfrow = c(2, 2))

plot(model)

# Reset plotting layout

par(mfrow = c(1, 1))

# ==========================================
# STEP 9B: ADDITIONAL MODEL DIAGNOSTICS
# ==========================================

# Extract model residuals

residual_values <- residuals(model)

# Extract fitted values

fitted_values <- fitted(model)

# Calculate Cook's distance

cooks_values <- cooks.distance(model)

# Display Cook's distance

print(cooks_values)

# Identify observations with relatively high influence

which(cooks_values > 4/nrow(patient_data))
#Both P001 and P010 deserve further investigation

# Calculate leverage

hatvalues(model)

# Display residuals

print(residual_values)

# ==========================================
# STEP 9C: SENSITIVITY ANALYSIS
# ==========================================

# Original regression model

model_full <- lm(
  systolic_bp ~ age,
  data = patient_data
)

# Create temporary dataset excluding P001 and P010

patient_data_sensitivity <- subset(
  patient_data,
  !patient_id %in% c("P001", "P010")
)
View(patient_data_sensitivity)
# Fit the comparison model

model_sensitivity <- lm(
  systolic_bp ~ age,
  data = patient_data_sensitivity
)

# Compare regression coefficients

coef(model_full)

coef(model_sensitivity)

# Compare R-squared values

summary(model_full)$r.squared

summary(model_sensitivity)$r.squared
#This suggests that excluding P001 and P010 together does not substantially change 
#the estimated relationship between age and systolic blood pressure.

#The R-squared also decreased slightly.

#Interestingly, the model still explains approximately 99.59% of the variation in 
#the remaining eight observations.

# ==========================================
# STEP 10: CONFIDENCE INTERVALS
# ==========================================

# Calculate 95% confidence intervals

confint(model, level = 0.95)

# Extract confidence interval for age only

confint(model, "age", level = 0.95)
#95% confidence interval of 0.75 to 0.83 mmHg per year.

# ==========================================
# STEP 10B: HYPOTHESIS TESTING
# ==========================================

# Display regression hypothesis test

summary(model)

# Extract the p-value for age

p_value <- summary(model)$coefficients["age", "Pr(>|t|)"]

print(p_value)

# Define significance level

alpha <- 0.05

# Make statistical decision

if (p_value < alpha) {
  print("Reject the null hypothesis")
} else {
  print("Fail to reject the null hypothesis")
}

# ==========================================
# STEP 11: PROFESSIONAL DATA VISUALIZATION
# ==========================================

# Load ggplot2

library(ggplot2)

# Create scatterplot with regression line

health_plot <- ggplot(
  patient_data,
  aes(x = age, y = systolic_bp)
) +
  geom_point(size = 3) +
  geom_smooth(
    method = "lm",
    se = TRUE
  ) +
  labs(
    title = "Relationship Between Age and Systolic Blood Pressure",
    x = "Patient Age (Years)",
    y = "Systolic Blood Pressure (mmHg)",
    caption = "Simulated patient dataset"
  ) +
  theme_minimal()

# Display the graph

print(health_plot)

# Save professional visualization

ggsave(
  filename = "Age_vs_Systolic_BP.png",
  plot = health_plot,
  width = 10,
  height = 7,
  dpi = 300
)

# ==========================================
# STEP 12: CONSOLIDATED RESULTS
# ==========================================

# Extract regression results

regression_results <- summary(model)$coefficients

# Extract confidence interval

confidence_interval <- confint(model, "age")

# Create final results table

final_results <- data.frame(
  Variable = "Age",
  Coefficient = regression_results["age", "Estimate"],
  Standard_Error = regression_results["age", "Std. Error"],
  P_Value = regression_results["age", "Pr(>|t|)"],
  Lower_95_CI = confidence_interval[1],
  Upper_95_CI = confidence_interval[2],
  R_Squared = summary(model)$r.squared
)

# Display results

print(final_results)

# Export results to CSV

write.csv(
  final_results,
  "Regression_Results.csv",
  row.names = FALSE
)

##################### cholesterol ~ age  ###############

cholesterol_model <- lm(
  cholesterol ~ age,
  data = patient_data
)
summary(cholesterol_model)
######### Does cholesterol increase with age? ###########
#H0 <=  zero (Cholesterol decrease with age)
#H1 > zero (Cholesterol increase with age))


# ==========================================
# CHOLESTEROL: ONE-SIDED HYPOTHESIS TEST
# ==========================================

# Extract t-statistic for age

t_value <- summary(cholesterol_model)$coefficients[
  "age", "t value"
]

# Extract degrees of freedom

df <- df.residual(cholesterol_model)

# Calculate one-sided p-value
# Alternative hypothesis: slope > 0

p_one_sided <- pt(
  t_value,
  df = df,
  lower.tail = FALSE #P(X>x)
)
print(p_one_sided)

# Statistical decision

alpha <- 0.05

if (p_one_sided < alpha) {
  print("Reject the null hypothesis")
} else {
  print("Fail to reject the null hypothesis")
}


# Generate four diagnostic plots

par(mfrow = c(2, 2))

plot(cholesterol_model)

# Reset plotting layout

par(mfrow = c(1, 1))

confint(cholesterol_model, level = 0.95)

cholesterol_plot <- ggplot(
  patient_data,
  aes(x = age, y = cholesterol)
) +
  geom_point(size = 3) +
  geom_smooth(
    method = "lm",
    se = TRUE
  ) +
  labs(
    title = "Relationship Between Age and cholesterol",
    x = "Patient Age (Years)",
    y = "cholesterol",
    caption = "Simulated patient dataset"
  ) +
  theme_minimal()

# Display the graph

print(cholesterol_plot)


