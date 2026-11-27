# Executive Summary

This project applies Python and machine-learning techniques to analyze financial transactions and predict transaction approval times.

The analysis uses a simulated dataset containing 500 financial transactions. The dataset includes variables such as transaction amount, quantity, unit price, category, department, and approval days.

The project follows a structured data-analysis and machine-learning workflow, including data cleaning, exploratory data analysis, feature engineering, categorical encoding, model training, and performance evaluation.

Three regression models were evaluated: Linear Regression, the original Random Forest Regressor, and a tuned Random Forest Regressor. Their performance was compared using Mean Absolute Error (MAE), Root Mean Squared Error (RMSE), and the coefficient of determination (R²).

Linear Regression achieved the best test-set performance, with an MAE of 1.2722 days, an RMSE of 1.6143 days, and an R² of 0.3665. Hyperparameter tuning improved the Random Forest model, but it did not outperform Linear Regression.

These findings suggest that Linear Regression was the most suitable model among those tested for this simulated dataset. However, the R² result indicates that substantial variation in approval times remains unexplained. Additional operational variables and real-world financial data would be necessary to investigate whether predictive performance could improve.

Overall, this project demonstrates the application of Python and supervised machine learning to a financial management problem while highlighting the importance of data quality, model evaluation, and responsible interpretation of results.

### 2.1 Business Problem

Financial management departments process transactions involving different amounts, categories, quantities, and organizational departments. These transactions may require different approval times depending on their characteristics and the approval process.

Long approval times can create administrative delays and make it more difficult to monitor financial operations efficiently.

The business problem addressed in this project is the prediction of financial transaction approval times using available transaction information.

By analyzing transaction characteristics, this project investigates whether machine-learning algorithms can identify patterns associated with approval duration and estimate the number of days required for a transaction to receive approval.

The analysis uses a simulated dataset and does not represent actual Army financial transaction records or establish real-world approval patterns.

### 2.2 Project Objectives

The main objective of this project is to develop and evaluate machine-learning models capable of predicting financial transaction approval times.

The specific objectives are:

1. **Data Exploration:** Examine the structure, distribution, and characteristics of the financial transaction dataset.

2. **Data Cleaning:** Identify and address missing values and duplicate observations to improve data quality.

3. **Feature Engineering:** Create additional variables, including high-value transaction indicators, price categories, and approval categories.

4. **Data Preprocessing:** Convert categorical variables into numerical representations using One-Hot Encoding and prepare numerical variables for machine-learning applications.

5. **Model Development:** Train and compare Linear Regression and Random Forest Regression models.

6. **Model Evaluation:** Assess predictive performance using Mean Absolute Error (MAE), Mean Squared Error (MSE), Root Mean Squared Error (RMSE), and R².

7. **Model Optimization:** Apply GridSearchCV to identify potentially better Random Forest hyperparameters.

8. **Interpretation:** Identify important predictive features, interpret model limitations, and formulate recommendations for future analysis.

## 3. Dataset Description and Variables

### 3.1 Dataset Overview

The dataset used in this project contains 500 simulated financial transactions. It was generated using Python to represent a simplified financial management environment in which transactions are submitted for review and approval.

Each transaction contains information about its category, department, quantity, unit price, total amount, and approval duration.

The dataset was designed to support the exploration of financial transaction patterns and the development of machine learning models capable of predicting transaction approval times.

Because the dataset is simulated, its patterns should not be interpreted as evidence of actual organizational behavior.

### 3.2 Dataset Variables

The dataset contains 11 variables:

| Variable | Description |
|---|---|
| Transaction_ID | Unique identifier for each transaction |
| Category | Financial transaction category |
| Department | Department submitting the transaction |
| Quantity | Number of items purchased |
| Unit_Price | Price per item |
| Amount | Total transaction amount |
| Approval_Days | Number of days required for approval |
| High_Value | Indicates whether the transaction exceeds $5,000 |
| Price_Category | Classifies unit prices as Low, Medium, or High |
| Approval_Category | Groups approval duration into Fast, Normal, or Slow |
| Cost_Per_Unit | Total amount divided by quantity |

### 3.3 Target and Predictive Variables

The target variable is **Approval_Days**, representing the number of days required to approve a financial transaction.

The predictive variables selected for the machine learning models were:

- Amount
- Quantity
- Unit_Price
- Category
- Department

The objective was to evaluate whether these transaction characteristics could help predict approval duration.

### 3.4 Dataset Limitations

The dataset was artificially generated for educational and analytical purposes. In particular, approval duration was generated using transaction amount and random variation. Therefore, the relationship identified by the models reflects the assumptions used to generate the dataset and may not represent real financial approval processes.

## 4. Data Cleaning and Preprocessing

### 4.1 Data Quality Assessment

Before conducting the analysis and developing machine learning models, the dataset was examined to identify potential data quality issues.

To simulate common problems encountered in real-world financial datasets, a modified copy of the original dataset was created. This version contained missing values in the Amount and Department columns, as well as one duplicated transaction.

The initial dataset contained 500 records. After introducing these issues, the modified dataset contained 501 records.

### 4.2 Handling Missing Values

Missing values were identified in two variables:

- Amount: 2 missing values.
- Department: 1 missing value.

The missing values in the Amount column were replaced using the median value. The median was selected because it is less sensitive to extreme values than the mean.

For the Department column, missing values were replaced using the mode, representing the most frequently occurring department.

### 4.3 Removing Duplicate Records

One duplicated transaction was identified and removed to prevent the same transaction from being counted more than once during the analysis.

### 4.4 Final Dataset Validation

After cleaning, the dataset contained 500 records and 7 original variables. The missing values and duplicated records had been addressed.

The cleaned dataset was then used as the foundation for subsequent exploratory data analysis, feature engineering, and machine learning preparation.

### 4.5 Data Preprocessing for Machine Learning

Additional preprocessing was performed to prepare the data for machine learning algorithms.

Categorical variables, including Category and Department, were transformed into numerical representations using one-hot encoding. This allowed the models to process categorical information.

A StandardScaler transformation was also explored to standardize numerical variables. This technique transforms numerical features so that they have a mean close to zero and a standard deviation close to one.

For the final modeling workflow, categorical encoding was incorporated into a Scikit-learn pipeline. This helped ensure that preprocessing was applied consistently during model training and prediction.

To reduce data leakage, preprocessing steps used for model evaluation should be fitted using training data rather than the entire dataset.

## 5. Exploratory Data Analysis (EDA)

### 5.1 Overview

Exploratory Data Analysis (EDA) was performed to understand the structure, distribution, and relationships within the financial transaction dataset.

The analysis focused on transaction amounts, financial categories, and the relationship between transaction characteristics and approval duration.

Python libraries, including Pandas, NumPy, Matplotlib, and Seaborn, were used to calculate descriptive statistics and create visualizations.

### 5.2 Descriptive Statistics

The dataset contained 500 financial transactions.

The average transaction amount was approximately $2,905.16. Descriptive statistics were used to examine the central tendency and variability of transaction amounts, including the mean, median, minimum, maximum, and standard deviation.

These measures provided an initial understanding of the financial distribution and helped identify differences between smaller and larger transactions.

### 5.3 Transaction Distribution by Category

The transactions were distributed across three financial categories:

- Supplies: 223 transactions (44.6%).
- Equipment: 153 transactions (30.6%).
- Travel: 124 transactions (24.8%).

Supplies represented the largest proportion of transactions, followed by Equipment and Travel.

This distribution provided an overview of the types of financial transactions represented in the simulated dataset.

### 5.4 Correlation Analysis

A correlation analysis was conducted to examine relationships between numerical variables.

The results showed the following approximate correlations:

| Variables | Correlation |
|---|---:|
| Unit_Price and Amount | 0.71 |
| Amount and Approval_Days | 0.68 |
| Unit_Price and Approval_Days | 0.45 |
| Quantity and Amount | -0.04 |
| Quantity and Unit_Price | -0.50 |

The strongest positive relationship with Approval_Days was observed for Amount, with a correlation coefficient of approximately 0.68.

This indicated that, within the simulated dataset, higher transaction amounts tended to be associated with longer approval durations.

However, correlation does not establish causation. Furthermore, the dataset was generated using a formula that incorporated transaction amount into approval duration. Therefore, this relationship reflects the design of the simulated data.

### 5.5 Key Findings

The exploratory analysis identified several important observations:

1. Supplies represented the largest transaction category.
2. Transaction amounts varied considerably across the dataset.
3. Amount showed a positive relationship with approval duration.
4. Unit_Price was also positively correlated with approval duration.
5. Quantity had a very weak direct correlation with Amount.

These findings helped guide the selection of predictive variables for the subsequent machine learning models.

### 5.6 Conclusion

The exploratory data analysis provided an initial understanding of the financial dataset and revealed relationships between transaction characteristics.

The results suggested that transaction amount could be an important predictive variable when estimating approval duration. These observations informed the development and evaluation of regression-based machine learning models.

## 6. Feature Engineering and Feature Selection

### 6.1 Feature Engineering

Feature engineering was performed to create additional variables that could provide a more detailed representation of financial transactions.

Four new variables were created:

**1. High_Value**

This variable classified transactions based on whether their total amount exceeded $5,000.

- Yes: Amount greater than $5,000.
- No: Amount less than or equal to $5,000.

**2. Price_Category**

This variable grouped transactions according to their unit price:

- Low: Unit price below $100.
- Medium: Unit price between $100 and $999.99.
- High: Unit price of $1,000 or more.

**3. Approval_Category**

This variable grouped transactions according to their approval duration:

- Fast: 2 days or fewer.
- Normal: Between 3 and 5 days.
- Slow: More than 5 days.

**4. Cost_Per_Unit**

This variable was calculated by dividing the total transaction amount by the quantity purchased.

The calculation was:

Cost_Per_Unit = Amount / Quantity

This variable provided an additional representation of the average cost per item.

### 6.2 Feature Selection

Following feature engineering, the predictive variables were selected for the machine learning models.

The final input variables were:

- Amount
- Quantity
- Unit_Price
- Category
- Department

The target variable was Approval_Days.

Approval_Category was excluded from the predictive variables because it was derived directly from the target variable. Including it could introduce data leakage and produce misleading model performance.

The other engineered variables were not included in the final model inputs.

### 6.3 Importance of Feature Engineering

Feature engineering helped expand the dataset beyond its original variables and demonstrated how financial information can be transformed into additional analytical features.

The final feature selection focused on transaction characteristics that could be available before the approval outcome was known.

These selected variables were subsequently used to train and evaluate the regression models.

## 7. Machine Learning Methodology

### 7.1 Problem Formulation

The objective of this project was to predict the number of days required to approve a financial transaction.

Since the target variable, Approval_Days, is numerical, the problem was formulated as a supervised regression task.

Supervised learning involves training a model using historical examples where the target outcome is already known. The model then learns patterns from these examples to predict outcomes for previously unseen observations.

### 7.2 Training and Testing Data

The cleaned dataset was divided into two subsets using Scikit-learn's train_test_split function.

The dataset was split as follows:

- Training set: 80% (400 observations).
- Testing set: 20% (100 observations).

The training dataset was used to develop the models, while the testing dataset was reserved for evaluating their predictive performance.

A random_state value of 42 was used to ensure reproducibility of the split.

### 7.3 Data Preprocessing Pipeline

A preprocessing pipeline was developed using Scikit-learn.

The categorical variables, Category and Department, were transformed using OneHotEncoder. The numerical variables were passed through the ColumnTransformer without additional transformations.

The preprocessing steps were incorporated into the modeling pipelines to ensure consistent treatment of categorical variables during training and prediction.

### 7.4 Linear Regression Model

Linear Regression was selected as the first predictive algorithm.

This model estimates the relationship between input variables and a numerical target by fitting a linear equation.

It served as a baseline model for predicting transaction approval duration.

The model was trained using the five selected predictive variables and evaluated using the testing dataset.

### 7.5 Random Forest Regression Model

Random Forest Regression was selected as a second algorithm to compare its performance with Linear Regression.

Random Forest is an ensemble learning method that combines predictions from multiple decision trees.

Unlike Linear Regression, it can capture more complex relationships and nonlinear patterns between input variables and the target variable.

The initial Random Forest model was configured with 100 decision trees and a random_state of 42.

### 7.6 Hyperparameter Optimization

To improve the Random Forest model, GridSearchCV was used to identify a better combination of hyperparameters.

The search evaluated different configurations of:

- Number of trees (n_estimators).
- Maximum tree depth (max_depth).
- Minimum samples required to split a node (min_samples_split).
- Minimum samples required at a leaf node (min_samples_leaf).

A five-fold cross-validation strategy was used, with negative mean absolute error as the scoring criterion.

The best configuration was then used to create an optimized Random Forest model.

### 7.7 Model Evaluation Metrics

Three primary evaluation metrics were used to compare model performance.

**Mean Absolute Error (MAE):** Measures the average absolute difference between actual and predicted approval days. Lower values indicate better predictive accuracy.

**Root Mean Squared Error (RMSE):** Measures prediction error while penalizing larger errors more heavily. Lower values indicate better performance.

**Coefficient of Determination (R²):** Measures how much of the variation in the target variable is explained by the model. Values closer to 1 generally indicate better explanatory performance.

These metrics provided complementary perspectives on the predictive performance of the models.

## 8. Model Results and Performance Comparison

### 8.1 Linear Regression Results

The Linear Regression model achieved the following results on the testing dataset:

- Mean Absolute Error (MAE): 1.2722 days.
- Root Mean Squared Error (RMSE): 1.6143 days.
- R-squared (R²): 0.3665.

These results indicate that the model's predictions differed from the actual approval duration by approximately 1.27 days on average.

The R² value of 0.3665 indicates that the model explained approximately 36.65% of the variation in approval duration within the testing dataset.

### 8.2 Original Random Forest Results

The initial Random Forest model produced the following results:

- Mean Absolute Error (MAE): 1.3826 days.
- Root Mean Squared Error (RMSE): 1.7747 days.
- R-squared (R²): 0.2343.

Compared with Linear Regression, the initial Random Forest model produced higher prediction errors and a lower R² value.

This indicated that the more complex algorithm did not provide better predictive performance on this particular dataset.

### 8.3 Optimized Random Forest Results

GridSearchCV was used to optimize the Random Forest model.

The best hyperparameter configuration identified was:

- n_estimators: 200.
- max_depth: 5.
- min_samples_split: 5.
- min_samples_leaf: 2.

The optimized model achieved the following testing results:

- Mean Absolute Error (MAE): 1.3503 days.
- Root Mean Squared Error (RMSE): 1.7102 days.
- R-squared (R²): 0.2890.

The optimized Random Forest performed better than the original Random Forest model across all three evaluation metrics. However, it did not outperform Linear Regression.

### 8.4 Comparison of Model Performance

The following table summarizes the results obtained from the three models.

| Model | MAE | RMSE | R² |
|---|---:|---:|---:|
| Linear Regression | 1.2722 | 1.6143 | 0.3665 |
| Random Forest | 1.3826 | 1.7747 | 0.2343 |
| Optimized Random Forest | 1.3503 | 1.7102 | 0.2890 |

### 8.5 Interpretation of Results

Linear Regression achieved the lowest MAE and RMSE and the highest R² value among the three models.

The optimization process improved the Random Forest model, reducing its MAE from 1.3826 to 1.3503 days and increasing its R² from 0.2343 to 0.2890.

Nevertheless, Linear Regression remained the strongest model based on the selected evaluation metrics.

One possible explanation is that the simulated dataset contains an approximately linear relationship between transaction amount and approval duration. This may have favored the Linear Regression algorithm.

### 8.6 Model Selection

Based on the testing results, Linear Regression was selected as the best-performing model for this project.

It demonstrated the lowest prediction errors and the highest explanatory performance among the evaluated algorithms.

However, its R² value of 0.3665 also indicates that a substantial proportion of variation in approval duration remained unexplained. Additional variables and real-world financial data would be necessary to assess whether the model could perform effectively in an actual financial management environment.

## 9. Model Interpretation and Diagnostic Analysis

### 9.1 Residual Analysis

Residual analysis was performed to examine the differences between actual and predicted approval durations.

A residual represents the difference between the actual value and the predicted value:

Residual = Actual Approval Days − Predicted Approval Days

Residuals were visualized using a scatter plot with predicted values on the horizontal axis and residuals on the vertical axis.

The horizontal reference line at zero represents perfect prediction.

The interpretation of residuals is as follows:

- Positive residual: The model underestimated the actual approval duration.
- Negative residual: The model overestimated the actual approval duration.
- Residual close to zero: The prediction was relatively close to the actual value.

The residual plot showed variations around the zero reference line, indicating that the model did not predict every transaction with the same level of accuracy.

Residual analysis provided an additional perspective on model performance beyond the numerical evaluation metrics.

### 9.2 Random Forest Feature Importance

Feature importance was examined using the Random Forest model to identify which input variables contributed most to its predictive decisions.

The results indicated that Amount was the dominant feature, accounting for approximately 69% of the model's total feature importance.

Unit_Price represented approximately 16%, while Quantity contributed approximately 6.7%. The remaining importance was distributed across the categorical variables.

These results suggest that the Random Forest model relied heavily on transaction amount when predicting approval duration.

### 9.3 Interpretation of Feature Importance

The importance of Amount is consistent with the positive relationship observed during exploratory data analysis.

However, feature importance does not establish a causal relationship. It indicates how the Random Forest model used variables to make predictions, not whether those variables directly cause changes in approval duration.

Furthermore, Amount was calculated using Quantity multiplied by Unit_Price. These variables are mathematically related, which can influence how feature importance is distributed among them.

### 9.4 Diagnostic Findings

The diagnostic analysis provided two important observations.

First, residual analysis demonstrated that prediction errors remained across individual transactions, indicating opportunities for further model improvement.

Second, feature importance showed that transaction amount played a dominant role in the Random Forest model's predictive process.

Together, these findings helped explain model behavior and identified areas for future investigation.

### 9.5 Limitations of Model Interpretation

The diagnostic findings must be interpreted within the context of the simulated dataset.

Because approval duration was generated partly using transaction amount, the dominance of Amount in the feature importance results was influenced by the dataset's construction.

Consequently, these findings should not be generalized to real financial approval systems without validation using actual organizational data.

## 10. Conclusion, Limitations, and Future Improvements

### 10.1 Project Conclusion

This project investigated the application of Python and machine learning techniques to financial data analysis, with a particular focus on predicting financial transaction approval duration.

A simulated dataset containing 500 financial transactions was developed and analyzed. The project followed a complete analytical workflow, including data cleaning, exploratory data analysis, feature engineering, data preprocessing, model development, and performance evaluation.

Three regression models were developed and compared: Linear Regression, Random Forest, and Optimized Random Forest.

Among the evaluated models, Linear Regression achieved the best overall performance, with a Mean Absolute Error of 1.2722 days, a Root Mean Squared Error of 1.6143 days, and an R² of 0.3665.

The Random Forest optimization process improved the original model's performance but did not outperform Linear Regression.

The findings demonstrated that machine learning can be applied to financial transaction data to identify patterns and estimate approval durations. The project also highlighted the importance of selecting appropriate algorithms, evaluating predictive performance, and interpreting model results carefully.

### 10.2 Project Limitations

Despite the successful implementation of the analytical workflow, several limitations should be considered.

**1. Simulated Dataset**

The dataset was artificially generated rather than collected from an actual financial management system. Consequently, its statistical relationships may not represent real organizational processes.

**2. Limited Dataset Size**

The analysis used 500 transactions. A larger dataset containing more observations and diverse transaction scenarios could provide a stronger basis for model development.

**3. Limited Predictive Variables**

The models relied on five input variables: Amount, Quantity, Unit_Price, Category, and Department.

Other potentially relevant factors, such as approval hierarchy, workload, budget availability, transaction urgency, and approval status, were not included.

**4. Limited Model Performance**

The best-performing model achieved an R² of 0.3665. This indicates that a substantial proportion of the variation in approval duration remained unexplained.

**5. Generalizability**

Because the dataset was simulated, the results cannot establish how accurately the selected model would perform in a real financial department.

### 10.3 Future Improvements

Several improvements could strengthen this project in future research and development.

**1. Use Real Financial Transaction Data**

The next stage would involve obtaining historical transaction records from an actual financial management environment. This would allow the model to learn from real approval patterns.

**2. Expand the Predictive Variables**

Additional variables could include:
- Transaction urgency.
- Approval level or hierarchy.
- Department workload.
- Budget availability.
- Number of required approvals.
- Transaction submission date.
- Weekends and holidays.

**3. Explore Additional Machine Learning Algorithms**

Future experiments could evaluate other regression algorithms, including:
- Gradient Boosting Regression.
- XGBoost.
- Support Vector Regression.
- Decision Tree Regression.

**4. Improve Model Validation**

Additional validation techniques, including repeated cross-validation and testing on new historical data, could provide a more reliable assessment of model performance.

**5. Develop a Practical Prediction Tool**

A future version of this project could include a simple application where financial personnel enter transaction information and receive an estimated approval duration.

### 10.4 Final Remarks

This project provided practical experience in applying Python, statistical analysis, data preprocessing, and machine learning to a financial data analysis problem.

Beyond model development, it demonstrated the importance of understanding the dataset, selecting appropriate predictive variables, comparing algorithms, and interpreting results within their limitations.

The project establishes a foundation for further exploration of predictive analytics, artificial intelligence, and machine learning applications in financial management.
