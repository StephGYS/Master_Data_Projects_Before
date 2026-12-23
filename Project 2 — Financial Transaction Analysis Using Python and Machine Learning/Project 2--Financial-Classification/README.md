# Financial Transaction Approval Prediction Using Machine Learning

## 1. Project Overview

This project applies machine learning techniques to financial transaction data to predict whether a transaction will be **Approved** or **Rejected**.

The objective is to explore financial transaction characteristics, prepare the dataset, develop classification models, and compare their predictive performance.

The project was developed using Python in the Spyder IDE through the Anaconda environment.

**Dataset:** 1,000 simulated financial transactions.

**Machine Learning Task:** Binary Classification.

**Target Variable:** `Approval_Status`

- Approved
- Rejected

> **Note:** This is an educational project using simulated data. The results do not represent the performance of a real financial institution's approval system.

## 2. Dataset Description

The dataset contains 1,000 transactions and 10 columns.

| Variable | Description |
|---|---|
| Transaction_ID | Unique transaction identifier |
| Category | Financial transaction category |
| Department | Department submitting the transaction |
| Quantity | Number of items |
| Unit_Price | Price per item |
| Amount | Total transaction amount |
| Budget_Available | Whether sufficient budget is available |
| Urgency | Transaction urgency level |
| Previous_Rejections | Number of previous rejections |
| Approval_Status | Final approval outcome (target) |

The approval distribution was:

| Approval Status | Transactions | Percentage |
|---|---:|---:|
| Approved | 511 | 51.1% |
| Rejected | 489 | 48.9% |
| **Total** | **1,000** | **100%** |

## 3. Project Workflow

### Step 1: Dataset Generation and Exploration

- Generated a simulated financial transaction dataset.
- Examined dataset dimensions, columns, and data types.
- Reviewed descriptive statistics.
- Examined missing values.
- Analyzed approval distribution.
- Compared average transaction amounts by approval status.
- Examined approval outcomes according to budget availability.

### Step 2: Data Preparation

Prepared the predictor variables and target variable.

**Predictors:**
- Category
- Department
- Quantity
- Unit_Price
- Amount
- Budget_Available
- Urgency

**Target:**
- Approval_Status

The dataset was divided into:

| Dataset | Observations | Percentage |
|---|---:|---:|
| Training | 800 | 80% |
| Testing | 200 | 20% |

### Step 3: Classification Models

Developed and evaluated three machine learning algorithms:

1. Logistic Regression
2. Decision Tree Classifier
3. Random Forest Classifier

A preprocessing pipeline was used to handle categorical and numerical features.

### Step 4: Model Evaluation

The models were evaluated using:

- Accuracy
- Precision
- Recall
- F1-score
- Confusion Matrix
- ROC Curve
- Area Under the Curve (AUC)

## 4. Model Performance

The following results were obtained using the 200 observations in the test dataset.

| Model | Accuracy | AUC |
|---|---:|---:|
| Logistic Regression | **82.5%** | **0.8992** |
| Random Forest | 81.0% | 0.8802 |
| Decision Tree | 79.0% | 0.8634 |

### Best Performing Model: Logistic Regression

Logistic Regression achieved the highest accuracy and AUC among the three models.

Its classification results were:

| Class | Precision | Recall | F1-score |
|---|---:|---:|---:|
| Approved | 0.79 | 0.89 | 0.84 |
| Rejected | 0.87 | 0.76 | 0.81 |

**Confusion Matrix:**

```text
                 Predicted
                 Approved  Rejected

Actual Approved      91       11
Actual Rejected      24       74
```

The model correctly classified 165 out of 200 test transactions.

## 5. Hyperparameter Tuning

GridSearchCV with five-fold cross-validation was used to optimize the Logistic Regression model.

Parameters tested:

- C: 0.01, 0.1, 1, 10, 100
- Class weight: None and balanced

**Best parameters:**

```python
{
    "classifier__C": 1,
    "classifier__class_weight": "balanced"
}
```

Best cross-validation AUC:

```text
0.9017
```

The tuned model achieved approximately the same test performance as the original Logistic Regression model:

- Accuracy: 82.5%
- AUC: 0.8992
- Rejected precision: 0.87
- Rejected recall: 0.76
- Rejected F1-score: 0.81

Hyperparameter tuning did not produce a meaningful improvement on the test dataset.

## 6. Conclusion

This project demonstrated the application of supervised machine learning to a financial transaction classification problem.

Three classification algorithms were developed and compared. Logistic Regression provided the strongest overall performance, achieving 82.5% accuracy and an AUC of 0.8992.

The project also demonstrated that increasing model complexity does not necessarily improve predictive performance.

Although the classification results are promising within this simulated dataset, the model should not be considered ready for real financial decisions. Further validation using real-world data would be necessary.

## 7. Technologies and Libraries

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- Spyder IDE
- Anaconda

## 8. Skills Demonstrated

- Data generation and exploration
- Data preprocessing
- Exploratory Data Analysis (EDA)
- Feature selection
- Machine learning pipelines
- Binary classification
- Logistic Regression
- Decision Trees
- Random Forest
- Model evaluation
- Confusion matrix interpretation
- ROC Curve and AUC analysis
- Hyperparameter optimization
- Cross-validation

## 9. Project Status

**Classification phase completed.**

The project established a complete classification workflow, from simulated dataset generation to model comparison and hyperparameter tuning.

Further improvements may include testing the models on real financial data and evaluating their performance on independent datasets.
