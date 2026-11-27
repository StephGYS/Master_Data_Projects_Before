import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# Create a financial dataset

transactions = {
    "Transaction_ID": ["T001", "T002", "T003", "T004", "T005"],
    "Amount": [250, 1500, 4800, 125, 9500],
    "Category": [
        "Supplies",
        "Travel",
        "Equipment",
        "Supplies",
        "Equipment"
    ],
    "Status": [
        "Approved",
        "Approved",
        "Pending",
        "Approved",
        "Review"
    ]
}

# Convert the data into a DataFrame

df = pd.DataFrame(transactions)

# Display the dataset

print(df)


# ==========================================
# LESSON 2: FINANCIAL STATISTICAL ANALYSIS
# ==========================================

# Calculate total expenditure
total = df["Amount"].sum()

# Calculate average transaction
average = df["Amount"].mean()

# Calculate median transaction
median = df["Amount"].median()

# Calculate minimum transaction
minimum = df["Amount"].min()

# Calculate maximum transaction
maximum = df["Amount"].max()

# Calculate standard deviation
std_deviation = df["Amount"].std()

# Display results

print("\nFINANCIAL STATISTICAL SUMMARY")

print("Total expenditure: $", total)
print("Average transaction: $", average)
print("Median transaction: $", median)
print("Minimum transaction: $", minimum)
print("Maximum transaction: $", maximum)
print("Standard deviation: $", std_deviation) #the spread of values around the mean.

print(df.describe()) 
#Q1 (25%): 25% of observations are at or below $250.
#Q2 (50%): The median is $1,500.
#Q3 (75%): 75% of observations are at or below $4,800.

# ==========================================
# Lesson 3: Exploratory Data Analysis (EDA)
# ==========================================

# Check missing values in each column

print(df.isnull().sum())

#Interpretation: Zero missing values means all five records have information in these four columns.

# Count duplicate rows

print("Duplicate records:", df.duplicated().sum())


#Detect outliers using IQR(Interquartile Range)
#An outlier is a data observation that is unusually far away from the other observations in a dataset.
# Calculate quartiles

Q1 = df["Amount"].quantile(0.25)
Q3 = df["Amount"].quantile(0.75)

# Calculate interquartile range

IQR = Q3 - Q1

# Calculate outlier boundaries

lower_bound = Q1 - 1.5 * IQR
upper_bound = Q3 + 1.5 * IQR

print("Q1:", Q1)
print("Q3:", Q3)
print("IQR:", IQR)

print("Lower boundary:", lower_bound)
print("Upper boundary:", upper_bound)

# Identify potential outliers

outliers = df[
    (df["Amount"] < lower_bound) |
    (df["Amount"] > upper_bound)
]

print("\nPotential outliers:\n",outliers)

# ==========================================
# LESSON 4 - VISUALIZATION 1: HISTOGRAM
# ==========================================

plt.figure(figsize=(9, 5))

sns.histplot(
    data=df,
    x="Amount",
    bins=5,
    kde=True
)

plt.title("Distribution of Financial Transactions")
plt.xlabel("Transaction Amount ($)")
plt.ylabel("Frequency")

plt.tight_layout()
plt.show()


# ==========================================
# LESSON 4 - VISUALIZATION 2: BOXPLOT
# ==========================================

plt.figure(figsize=(9, 5))

sns.boxplot(
    data=df,
    x="Amount"
)

plt.title("Boxplot of Financial Transactions")
plt.xlabel("Transaction Amount ($)")

plt.tight_layout()
plt.show()


# ==========================================
# LESSON 4 - VISUALIZATION 3: BAR CHART
# ==========================================

category_totals = df.groupby("Category")["Amount"].sum()

plt.figure(figsize=(9, 5))

sns.barplot(
    x=category_totals.index,
    y=category_totals.values
)

plt.title("Total Financial Expenditure by Category")
plt.xlabel("Financial Category")
plt.ylabel("Total Amount ($)")

plt.tight_layout()
plt.show()

print("\nCATEGORY EXPENDITURE")
print(category_totals)


# ==========================================
# LESSON 4 - VISUALIZATION 4: PIE CHART
# ==========================================

# Calculate total expenditure by category

category_totals = df.groupby("Category")["Amount"].sum()

# Create pie chart

plt.figure(figsize=(8, 8))

plt.pie(
    category_totals,
    labels=category_totals.index,
    autopct="%1.2f%%", #add pourcentage on chart
    startangle=90,
    explode=(0.05, 0, 0) #separate a slice
)

plt.title("Total Financial Expenditure by Category")

plt.tight_layout()
plt.show()


# ==========================================
# LESSON 5: GENERATE 500 FINANCIAL TRANSACTIONS
# ==========================================


# Create a reproducible random generator
rng = np.random.default_rng(42)

# Number of transactions
n = 500

# Generate transaction categories
categories = rng.choice(
    ["Equipment", "Supplies", "Travel"],
    size=n,
    p=[0.30, 0.45, 0.25]
)

# Generate departments
departments = rng.choice(
    ["Finance", "Operations", "Logistics", "IT"],
    size=n
)

# Generate quantities and unit prices
quantity = np.select(
    [
        categories == "Equipment",
        categories == "Supplies",
        categories == "Travel"
    ],
    [
        rng.integers(1, 8, size=n),
        rng.integers(1, 50, size=n),
        rng.integers(1, 6, size=n)
    ]
).astype(int)

unit_price = np.select(
    [
        categories == "Equipment",
        categories == "Supplies",
        categories == "Travel"
    ],
    [
        rng.uniform(200, 2500, size=n),
        rng.uniform(5, 150, size=n),
        rng.uniform(100, 1200, size=n)
    ]
)

# Calculate total transaction amounts
amount = quantity * unit_price

# Generate approval time
approval_noise = rng.normal(0, 1.8, size=n)

approval_days = np.clip(
    1 + amount / 2000 + approval_noise,
    1,
    30
).round().astype(int)

# Create the dataset
df_large = pd.DataFrame({
    "Transaction_ID": [
        f"TR{i:04d}" for i in range(1, n + 1)
    ],
    "Category": categories,
    "Department": departments,
    "Quantity": quantity,
    "Unit_Price": unit_price.round(2),
    "Amount": amount.round(2),
    "Approval_Days": approval_days
})

# Display the first five transactions
print("\nFIRST FIVE TRANSACTIONS")
print(df_large.head())

# Display dataset dimensions
print("\nDATASET DIMENSIONS")
print(df_large.shape)

# Display information
print("\nDATASET INFORMATION")
print(df_large.info())

# Save the dataset
df_large.to_csv(
    "financial_transactions_500.csv",
    index=False
)

print("\n500 transactions generated successfully!")

# Average transaction amount
print(df_large["Amount"].mean())

# Frequency of each category
print(df_large["Category"].value_counts())

print("Dimensions:", df_large.shape)

print("Average amount:", df_large["Amount"].mean())

print("\nCategory frequencies:")
print(df_large["Category"].value_counts())


# ==========================================
# LESSON 6: CORRELATION ANALYSIS
# ==========================================

# Select numerical variables

numeric_data = df_large[
    ["Quantity", "Unit_Price", "Amount", "Approval_Days"]
]

# Calculate correlation matrix

correlation_matrix = numeric_data.corr()

# Display results

print("\nCORRELATION MATRIX")
print(correlation_matrix)

correlation_matrix.loc["Quantity", "Amount"]


# ==========================================
# CORRELATION HEATMAP
# ==========================================

plt.figure(figsize=(9, 6))

sns.heatmap(
    correlation_matrix,
    annot=True,
    cmap="coolwarm",
    fmt=".2f",
    vmin=-1,
    vmax=1
)

plt.title("Financial Transaction Correlation Matrix")

plt.tight_layout()
plt.show()


# ==========================================
# LESSON 6: SCATTERPLOT ANALYSIS
# ==========================================

# Plot 1: Unit Price vs Amount

plt.figure(figsize=(8, 5))

sns.scatterplot(
    data=df_large,
    x="Unit_Price",
    y="Amount"
)

plt.title("Unit Price vs Transaction Amount")
plt.xlabel("Unit Price ($)")
plt.ylabel("Transaction Amount ($)")

plt.tight_layout()
plt.show()


# Plot 2: Amount vs Approval Days

plt.figure(figsize=(8, 5))

sns.scatterplot(
    data=df_large,
    x="Amount",
    y="Approval_Days"
)

plt.title("Transaction Amount vs Approval Days")
plt.xlabel("Transaction Amount ($)")
plt.ylabel("Approval Days")

plt.tight_layout()
plt.show()


# ==========================================
# LESSON 7: DATA QUALITY AUDIT
# ==========================================

# 1. Check missing values

print("\nMISSING VALUES")
print(df_large.isnull().sum())


# 2. Check duplicate records

print("\nDUPLICATE RECORDS")
print(df_large.duplicated().sum())


# 3. Check data types

print("\nDATA TYPES")
print(df_large.dtypes)


# 4. Check dataset information

print("\nDATASET INFORMATION")
df_large.info()


# 5. Check numerical summary

print("\nNUMERICAL SUMMARY")
print(df_large.describe())




# Create a copy of original dataset
df_dirty = df_large.copy()

# Introduce missing values
df_dirty.loc[10, "Amount"] = np.nan
df_dirty.loc[25, "Amount"] = np.nan
df_dirty.loc[30, "Department"] = np.nan

# Introduce one duplicate transaction
df_dirty = pd.concat(
    [df_dirty, df_dirty.iloc[[0]]],
    ignore_index=True
)

print(df_dirty.shape)

print(df_dirty.head())


# ==========================================
# LESSON 8: CLEANING THE DATASET
# ==========================================

# Step 1: Remove duplicate records

df_clean = df_dirty.drop_duplicates().copy()

# Step 2: Fill missing Amount values with median

amount_median = df_clean["Amount"].median()

df_clean["Amount"] = (
    df_clean["Amount"].fillna(amount_median)
)

# Step 3: Fill missing Department with mode

department_mode = df_clean["Department"].mode()[0]

df_clean["Department"] = (
    df_clean["Department"].fillna(department_mode)
)

# Step 4: Verify the cleaned dataset

print("\nCLEANED DATASET")

print("Dimensions:", df_clean.shape)

print("\nMissing values:")
print(df_clean.isnull().sum())

print("\nDuplicate records:")
print(df_clean.duplicated().sum())


# ==========================================
# LESSON 9: FEATURE ENGINEERING
# EXERCISE 1 - HIGH VALUE TRANSACTIONS
# ==========================================


# Create a copy of the clean dataset

df_features = df_clean.copy()

# Create a new feature

df_features["High_Value"] = np.where(
    df_features["Amount"] > 5000,
    "Yes",
    "No"
)

# Display results

print("\nHIGH VALUE TRANSACTION ANALYSIS")

print(
    df_features[
        ["Transaction_ID", "Amount", "High_Value"]
    ].head(15)
)

# Count high-value transactions

print("\nHIGH VALUE COUNTS")

print(df_features["High_Value"].value_counts())


# ==========================================
# EXERCISE 2 - PRICE CATEGORY
# ==========================================

conditions = [
    df_features["Unit_Price"] < 100,

    (df_features["Unit_Price"] >= 100) &
    (df_features["Unit_Price"] < 1000),

    df_features["Unit_Price"] >= 1000
]

choices = ["Low", "Medium", "High"]

df_features["Price_Category"] = np.select(
    conditions,
    choices,
    default="Unknown"
)

print("\nPRICE CATEGORY ANALYSIS")

print(
    df_features[
        ["Unit_Price", "Price_Category"]
    ].head(15)
)

print("\nPRICE CATEGORY COUNTS")

print(df_features["Price_Category"].value_counts())


# ==========================================
# EXERCISE 3 - APPROVAL CATEGORY
# ==========================================

conditions = [
    df_features["Approval_Days"] <= 2,

    (df_features["Approval_Days"] > 2) &
    (df_features["Approval_Days"] <= 5),

    df_features["Approval_Days"] > 5
]

choices = ["Fast", "Normal", "Slow"]

df_features["Approval_Category"] = np.select(
    conditions,
    choices,
    default="Unknown"
)

print("\nAPPROVAL PERFORMANCE")

print(
    df_features[
        ["Amount", "Approval_Days", "Approval_Category"]
    ].head(15)
)

print("\nAPPROVAL CATEGORY COUNTS")

print(df_features["Approval_Category"].value_counts())


# ==========================================
# EXERCISE 4 - COST PER UNIT
# ==========================================

df_features["Cost_Per_Unit"] = (
    df_features["Amount"] / df_features["Quantity"]
)

print("\nCOST PER UNIT ANALYSIS")

print(
    df_features[
        ["Quantity", "Amount", "Cost_Per_Unit"]
    ].head(15)
)

print("\nUPDATED DATASET")
print(df_features.head())

print("\nNEW DATASET DIMENSIONS")
print(df_features.shape)
print(df_features.columns.tolist())
#df_features.to_csv('features', index=False,encoding='utf-8')
#pd.read_csv('features')

# ==========================================
# Lesson 10 — Encoding and scaling
# ==========================================

## Select categorical variables
categorical_data = df_features[
    ["Category", "Department", "Price_Category", "Approval_Category"]
]

# Apply one-hot encoding
encoded_data = pd.get_dummies(
    categorical_data,
    dtype=int
)
#print(encoded_data.columns.tolist())

# Display the first five rows
print(encoded_data.head())

# Display the new dimensions
print(encoded_data.shape)

## Numerical scaling
from sklearn.preprocessing import StandardScaler
numeric_data = df_features[
    ["Quantity", "Unit_Price", "Amount", "Approval_Days"]
]
scaler = StandardScaler()

scaled_data = scaler.fit_transform(numeric_data)

# Convert the result back into a DataFrame
scaled_df = pd.DataFrame(
    scaled_data,
    columns=numeric_data.columns
)
print(scaled_df.head())

print("MEANS AFTER SCALING")
print(scaled_df.mean())

print("STANDARD DEVIATIONS AFTER SCALING")
print(scaled_df.std())



# ==========================================
#Lesson 11 — Train/Test Split for Regression
# ==========================================
from sklearn.model_selection import train_test_split
from sklearn.compose import ColumnTransformer
from sklearn.preprocessing import OneHotEncoder
from sklearn.pipeline import Pipeline
from sklearn.linear_model import LinearRegression

#### MODEL to predict the actual number of approval days ####
# Select input variables
X = df_features[
    ["Amount", "Quantity", "Unit_Price",
     "Category", "Department"]
]

# Select target variable
y = df_features["Approval_Days"]

print("Features:")
print(X.head())

print("\nTarget:")
print(y.head())

#Split the dataset
X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.20, #20% assigned to the testing data
    random_state=42
)

print("Training features:", X_train.shape)
print("Testing features:", X_test.shape)

print("Training target:", y_train.shape)
print("Testing target:", y_test.shape)

#Prepare categorical variables
preprocessor = ColumnTransformer(
    transformers=[
        ("categorical",
         OneHotEncoder(handle_unknown="ignore"),
         ["Category", "Department"])
    ],
    remainder="passthrough"
)


# ==========================================
#Lesson 12 — Build your first Linear Regression model
# ==========================================

#Step 1: Create the preprocessing and model pipeline
from sklearn.preprocessing import OneHotEncoder
from sklearn.pipeline import Pipeline
from sklearn.linear_model import LinearRegression

# Identify categorical columns
categorical_features = ["Category", "Department"]

# Prepare categorical encoding
preprocessor = ColumnTransformer(
    transformers=[
        ("cat",
         OneHotEncoder(handle_unknown="ignore"),
         categorical_features)
    ],
    remainder="passthrough"
)

# Create machine learning pipeline
model = Pipeline(
    steps=[
        ("preprocessor", preprocessor),
        ("regressor", LinearRegression())
    ]
)

#Step 2: Train the model
model.fit(X_train, y_train)

print("Model training completed!")

#Step 3: Make predictions
y_pred = model.predict(X_test)

print("First 10 predictions:")
print(y_pred[:10])

#Step 4: Compare predictions with actual results
comparison = pd.DataFrame({
    "Actual_Days": y_test.values,
    "Predicted_Days": y_pred
})

print(comparison.head(10))

# ==========================================
#Lesson 13 — Evaluate your model
# ==========================================

from sklearn.metrics import (
    mean_absolute_error,
    mean_squared_error,
    r2_score
)
import numpy as np

mae = mean_absolute_error(y_test, y_pred)

mse = mean_squared_error(y_test, y_pred)

rmse = np.sqrt(mse)

r2 = r2_score(y_test, y_pred)

print("MODEL PERFORMANCE")
print("-----------------")
print("MAE:", mae)
print("MSE:", mse)
print("RMSE:", rmse)
print("R2 Score:", r2)

# At this stage, I would describe it as a useful first model, but not yet a strong predictive model.
# Why?
# - Its average absolute error is about 1.27 days.
# - It explains only 36.65% of the test-set variation.
# - We need to investigate whether other variables or nonlinear relationships could improve predictions.

# Lesson 14 — Understand model errors visually
plt.figure(figsize=(8, 6))

plt.scatter(y_test, y_pred)

plt.xlabel("Actual Approval Days")
plt.ylabel("Predicted Approval Days")

plt.title("Actual vs Predicted Approval Days")

# Perfect prediction reference line
plt.plot(
    [y_test.min(), y_test.max()],
    [y_test.min(), y_test.max()],
    linestyle="--"
)
plt.show()

#Residual Analysis
comparison["Residual"] = (
    comparison["Actual_Days"] -
    comparison["Predicted_Days"]
)
print(comparison.head(10))

#Visualize residuals
plt.figure(figsize=(8, 6))

plt.scatter(
    comparison["Predicted_Days"],
    comparison["Residual"]
)

plt.axhline(y=0, linestyle="--")

plt.xlabel("Predicted Approval Days")
plt.ylabel("Residuals")

plt.title("Residual Analysis")

plt.show()

# ==========================================
# Random Forest Regression
# ==========================================
from sklearn.ensemble import RandomForestRegressor
# Create the model
rf_model = Pipeline(
    steps=[
        ("preprocessor", preprocessor),
        ("regressor", RandomForestRegressor(
            n_estimators=100,
            random_state=42
        ))
    ]
)
# Train the model
rf_model.fit(X_train, y_train)
# Make the predictions
rf_pred = rf_model.predict(X_test)
#Comparaison 
comparison_rf = pd.DataFrame({
    "Actual_Days": y_test.values,
    "Predicted_Days_rf": rf_pred 
})
print(comparison_rf.head(10))
# Evaluate the model
rf_mae = mean_absolute_error(y_test, rf_pred)

rf_mse = mean_squared_error(y_test, rf_pred)

rf_rmse = np.sqrt(rf_mse)

rf_r2 = r2_score(y_test, rf_pred)

print("RANDOM FOREST PERFORMANCE")
print("MAE:", rf_mae)
print("MSE:", rf_mse)
print("RMSE:", rf_rmse)
print("R2:", rf_r2)

#print("First 10 Random Forest predictions:")
#print(rf_pred[:10])
print("Random Forest training completed!")

model_comparison = pd.DataFrame({
    "Model": [
        "Linear Regression",
        "Random Forest"
    ],
    "MAE": [mae, rf_mae],
    "MSE": [mse, rf_mse],
    "RMSE": [rmse, rf_rmse],
    "R2": [r2, rf_r2]
})
print(model_comparison)

model_comparison.plot(
    x="Model",
    y=["MAE", "RMSE"],
    kind="bar",
    figsize=(8, 5)
)

plt.title("Model Error Comparison")
plt.ylabel("Error in Days")
plt.xticks(rotation=0)
plt.show()

#Lesson 15 — Feature Importance and Model Improvement.

# Extract the trained Random Forest model
rf_regressor = rf_model.named_steps["regressor"]

# Get the encoded feature names
feature_names = (
    rf_model.named_steps["preprocessor"]
    .get_feature_names_out()
)

# Extract feature importance
importance = rf_regressor.feature_importances_
# The algorithm calculates how much each feature contributes to reducing prediction error across those trees.
# Create a DataFrame
importance_df = pd.DataFrame({
    "Feature": feature_names,
    "Importance": importance
})
# Sort from highest to lowest
importance_df = importance_df.sort_values(
    by="Importance",
    ascending=False
)
print(importance_df)
#Important: An importance score of 0.69 does not mean that Amount causes 69% of approval delays. 
#It means that it accounts for approximately 69% of the model's total impurity-based importance.

#visualize the results
plt.figure(figsize=(10, 6))

plt.barh(
    importance_df["Feature"],
    importance_df["Importance"]
) #creates a horizontal bar chart.

plt.xlabel("Importance")
plt.ylabel("Features")
plt.title("Random Forest Feature Importance")

plt.gca().invert_yaxis() #reverses the vertical axis
plt.show()

# ==========================================
# Lesson 16 — Hyperparameter Tuning
# ==========================================
from sklearn.model_selection import GridSearchCV
# GridSearchCV: which systematically tests different combinations of 
# hyperparameters(n_estimators, max_depth, min_samples_split) using cross-validation.
param_grid = {
    "regressor__n_estimators": [50, 100, 200],
    "regressor__max_depth": [None, 5, 10],
    "regressor__min_samples_split": [2, 5],
    "regressor__min_samples_leaf": [1, 2]
}

grid_search = GridSearchCV(
    estimator=rf_model,
    param_grid=param_grid,
    cv=5,
    scoring="neg_mean_absolute_error",
    n_jobs=-1
)

grid_search.fit(X_train, y_train)

print("Best parameters:")
print(grid_search.best_params_)

print("\nBest cross-validation MAE:")
print(-grid_search.best_score_)
# There is an apparent improvement, but these values come from different evaluation procedures. 
# We must evaluate the tuned model on the same untouched test set before declaring it better.

# ==========================================
# Lesson 16 — Evaluate the tuned model
# ==========================================
# Retrieve the best tuned model
best_rf_model = grid_search.best_estimator_

# Make predictions on the test data
best_rf_pred = best_rf_model.predict(X_test)

# Calculate evaluation metrics
best_mae = mean_absolute_error(y_test, best_rf_pred)

best_mse = mean_squared_error(y_test, best_rf_pred)

best_rmse = np.sqrt(best_mse)

best_r2 = r2_score(y_test, best_rf_pred)

# Display results
print("TUNED RANDOM FOREST PERFORMANCE")
print("--------------------------------")
print("MAE:", best_mae)
print("MSE:", best_mse)
print("RMSE:", best_rmse)
print("R2:", best_r2)

#Compare all three models
final_comparison = pd.DataFrame({
    "Model": [
        "Linear Regression",
        "Original Random Forest",
        "Tuned Random Forest"
    ],
    "MAE": [mae, rf_mae, best_mae],
    "RMSE": [rmse, rf_rmse, best_rmse],
    "R2": [r2, rf_r2, best_r2]
})

print(final_comparison)
