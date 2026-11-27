# Executive Summary

This project applies Python and machine-learning techniques to analyze financial transactions and predict transaction approval times.

The analysis uses a simulated dataset containing 500 financial transactions. The dataset includes variables such as transaction amount, quantity, unit price, category, department, and approval days.

The project follows a structured data-analysis and machine-learning workflow, including data cleaning, exploratory data analysis, feature engineering, categorical encoding, model training, and performance evaluation.

Three regression models were evaluated: Linear Regression, the original Random Forest Regressor, and a tuned Random Forest Regressor. Their performance was compared using Mean Absolute Error (MAE), Root Mean Squared Error (RMSE), and the coefficient of determination (R²).

Linear Regression achieved the best test-set performance, with an MAE of 1.2722 days, an RMSE of 1.6143 days, and an R² of 0.3665. Hyperparameter tuning improved the Random Forest model, but it did not outperform Linear Regression.

These findings suggest that Linear Regression was the most suitable model among those tested for this simulated dataset. However, the R² result indicates that substantial variation in approval times remains unexplained. Additional operational variables and real-world financial data would be necessary to investigate whether predictive performance could improve.

Overall, this project demonstrates the application of Python and supervised machine learning to a financial management problem while highlighting the importance of data quality, model evaluation, and responsible interpretation of results.
