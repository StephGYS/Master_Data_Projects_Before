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

