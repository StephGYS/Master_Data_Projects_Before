
import pandas as pd
import numpy as np

############################################################
# Lesson 1 -- Create a financial dataset
############################################################


# Set random seed for reproducibility
rng = np.random.default_rng(42)

# Number of transactions
n = 1000

# Generate transaction characteristics
categories = rng.choice(
    ["Equipment", "Supplies", "Travel"],
    size=n
)

departments = rng.choice(
    ["Finance", "IT", "Logistics", "Operations"],
    size=n
)

quantity = rng.integers(1, 20, size=n)

unit_price = rng.choice(
    [50, 100, 250, 500, 1000, 2000, 5000],
    size=n
)

amount = quantity * unit_price

budget_available = rng.choice(
    ["Yes", "No"],
    size=n,
    p=[0.75, 0.25]
)

urgency = rng.choice(
    ["Low", "Medium", "High"],
    size=n
)

previous_rejections = rng.integers(0, 5, size=n)

# Create approval probability score
score = (
    2.0
    + 1.2 * (budget_available == "Yes")
    - 0.0003 * amount
    - 0.5 * previous_rejections
    + 0.3 * (urgency == "High")
)

# Convert score into probability
probability = 1 / (1 + np.exp(-score))

# Generate approval outcome
approval_status = np.where(
    rng.random(n) < probability,
    "Approved",
    "Rejected"
)

# Create DataFrame
df_classification = pd.DataFrame({
    "Transaction_ID": [
        f"TR{i:04d}" for i in range(1, n + 1)
    ],
    "Category": categories,
    "Department": departments,
    "Quantity": quantity,
    "Unit_Price": unit_price,
    "Amount": amount,
    "Budget_Available": budget_available,
    "Urgency": urgency,
    "Previous_Rejections": previous_rejections,
    "Approval_Status": approval_status
})

# Display dataset
print(df_classification.head())

print("\nDataset shape:")
print(df_classification.shape)
print(df_classification.columns.tolist())

print("\nApproval distribution:")
print(df_classification["Approval_Status"].value_counts())
#df_classification.to_csv('classification', index=False,encoding='utf-8') #
#pd.read_csv('classification') #

############################################################
# Lesson 2 — Explore the dataset
############################################################

# 1. Dataset information
print("\nDataset Information:")
print(df_classification.info())

# 2. Statistical summary
print("\nStatistical Summary:")
print(df_classification.describe())

# 3. Missing values
print("\nMissing Values:")
print(df_classification.isnull().sum())

# 4. Approval distribution in percentages
print("\nApproval Percentages:")
print(
    df_classification["Approval_Status"]
    .value_counts(normalize=True) * 100
)

# 5. Average transaction amount by approval status
print("\nAverage Amount by Approval Status:")
print(
    df_classification.groupby("Approval_Status")["Amount"]
    .mean()
)
#print(df_classification.groupby("Approval_Status")["Amount"].value_counts(normalize=False))

  # 6. Approval status by budget availability
print("\nApproval Status by Budget:")
print(
    pd.crosstab(
        df_classification["Budget_Available"],
        df_classification["Approval_Status"]
    )
)
#Rejected transactions have a much higher average amount than approved transactions.
#This suggests that transaction amount may be an important predictor of approval status.

#- When budget was unavailable, approximately 34.7% were approved.
#- When budget was available, approximately 56.4% were approved.
#Interpretation: Transactions with available budgets had a higher approval rate in this simulated dataset.

#Important machine learning concept
#We have discovered two potentially useful predictors:
#1. Amount
#2. Budget_Available
#The classification model will examine these variables alongside the other selected features to learn patterns associated 
#with Approved and Rejected transactions.


############################################################
# Lesson 3 — Prepare the data for classification
############################################################


from sklearn.model_selection import train_test_split

# Select predictive variables
X = df_classification[
    [   
        "Category",
        "Department",
        "Quantity",
        "Unit_Price",
        "Amount",
        "Budget_Available",
        "Urgency",
        "Previous_Rejections"
    ]
]

# Select target variable
y = df_classification["Approval_Status"]

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.20,
    random_state=42,
    stratify=y #parameter preserved the proportions of the two classes in both datasets.
)

# Display dataset dimensions
print("X_train:", X_train.shape)
print("X_test:", X_test.shape)

print("y_train:", y_train.shape)
print("y_test:", y_test.shape)

# Check target distribution
print("\nTraining target distribution:")
print(y_train.value_counts())

print("\nTesting target distribution:")
print(y_test.value_counts())


############################################################
# Lesson 4 — Logistic Regression
############################################################

from sklearn.compose import ColumnTransformer
from sklearn.preprocessing import OneHotEncoder, StandardScaler
from sklearn.pipeline import Pipeline
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score

# Identify categorical and numerical variables
categorical_features = [
    "Category",
    "Department",
    "Budget_Available",
    "Urgency"
]

numerical_features = [
    "Quantity",
    "Unit_Price",
    "Amount",
    "Previous_Rejections"
]

# Preprocessing
preprocessor = ColumnTransformer( #ColumnTransformer:applies the appropriate preprocessing to each group of variables.
    transformers=[
        (
            "cat",
            OneHotEncoder(handle_unknown="ignore"), #converts categorical variables into numerical columns.converts categorical variables into numerical columns.
            categorical_features
        ),
        (
            "num",
            StandardScaler(), #standardizes numerical variables.
            numerical_features
        )
    ]
)

# Create Logistic Regression pipeline
log_model = Pipeline(steps=[ 
    ("preprocessor", preprocessor),
    ("classifier", LogisticRegression(max_iter=1000))
]) #Pipeline: combines preprocessing and model training.

# Train model
log_model.fit(X_train, y_train)

# Make predictions
y_pred = log_model.predict(X_test)

#Comparaison 
comparison_LR = pd.DataFrame({
    "Actual_Status": y_test.values,
    "Predicted_Status": y_pred 
})
print(comparison_LR.head(10))

# Evaluate accuracy
accuracy = accuracy_score(y_test, y_pred)
#accuracy_score(): calculates the proportion of correct predictions.

print("Logistic Regression Accuracy:", accuracy)
print("Accuracy Percentage:", accuracy * 100)
#This means the model correctly classified 80% of the transactions in the test dataset.

############################################################
# Lesson 5 — Confusion Matrix
############################################################

from sklearn.metrics import confusion_matrix
from sklearn.metrics import ConfusionMatrixDisplay
from sklearn.metrics import classification_report
import matplotlib.pyplot as plt

# Calculate confusion matrix
cm = confusion_matrix(
    y_test,
    y_pred,
    labels=["Approved", "Rejected"]
)

print("Confusion Matrix:")
print(cm)

# Visualize confusion matrix
display = ConfusionMatrixDisplay(
    confusion_matrix=cm,
    display_labels=["Approved", "Rejected"]
)

display.plot(cmap="Blues")
plt.title("Logistic Regression - Confusion Matrix")
plt.show()
#Your model correctly classified:
#  - 91 approved transactions.
#  - 69 rejected transactions.
#It incorrectly classified:
#  - 7 rejected transactions as approved.
#  - 33 approved transactions as rejected.
# On all 200 test data , The model is much better at identifying approved transactions than rejected ones.

#Classification report 
print(classification_report(y_test, y_pred))
#Precision: When the model predicts a class, how often is it correct?

#For Rejected, precision is 91%. This means that when the model predicts Rejected, 
  # it is correct about 91% of the time.

#Recall: Of all actual transactions belonging to a class, how many did the model identify?
  #For Rejected, recall is 68%. It identified 69 of the 102 actually rejected transactions.

#F1-score: Combines precision and recall into one measurement. 
  #Higher is generally better.

# Accuracy: Your model achieved 80%.

#Our model has a weakness: it misses 33 rejected transactions.

#In a real financial environment, incorrectly approving a transaction that should be rejected could create financial risk.

#Therefore, we should pay attention to the recall of the Rejected class, not just overall accuracy.

############################################################
# Lesson 6 — ROC Curve and AUC
############################################################

from sklearn.metrics import roc_curve, roc_auc_score
import matplotlib.pyplot as plt

# Get probability of each class
y_probability = log_model.predict_proba(X_test)
 
# Find the column corresponding to Rejected
rejected_index = list(
    log_model.classes_
).index("Rejected")

rejected_probability = y_probability[:, rejected_index]

# Convert actual labels into binary values
y_test_binary = (y_test == "Rejected").astype(int)

# Calculate ROC and AUC
fpr, tpr, thresholds = roc_curve(
    y_test_binary,
    rejected_probability
)

auc_score = roc_auc_score(
    y_test_binary,
    rejected_probability
)

print("ROC AUC:", auc_score)

# Plot ROC curve
plt.plot(fpr, tpr, label=f"Logistic Regression AUC = {auc_score:.3f}")
plt.plot([0, 1], [0, 1], linestyle="--")

plt.xlabel("False Positive Rate")
plt.ylabel("True Positive Rate")
plt.title("ROC Curve - Logistic Regression")
plt.legend()
plt.show()

#This means the model has approximately a 90.5% chance of assigning a higher predicted 
# rejection probability to a randomly selected rejected transaction than to a randomly 
# selected approved transaction.


############################################################
#Lesson 7: Decision Tree Classifier
############################################################

from sklearn.tree import DecisionTreeClassifier

# Create Decision Tree pipeline
tree_model = Pipeline(steps=[
    ("preprocessor", preprocessor),
    ("classifier", DecisionTreeClassifier(
        random_state=42,
        max_depth=5
    ))
])

# Train model
tree_model.fit(X_train, y_train)

# Make predictions
tree_pred = tree_model.predict(X_test)

# Evaluate accuracy
tree_accuracy = accuracy_score(y_test, tree_pred)

#Comparaison 
comparison_DT = pd.DataFrame({
    "Actual_Status": y_test.values,
    "Predicted_Status_DT": tree_pred 
})
print(comparison_DT.head(10))

print("Decision Tree Accuracy:", tree_accuracy)
print("Decision Tree Accuracy Percentage:", tree_accuracy * 100)

############################################################
# Lesson 7 — Evaluate Decision Tree
############################################################

from sklearn.metrics import confusion_matrix
from sklearn.metrics import classification_report
from sklearn.metrics import ConfusionMatrixDisplay
import matplotlib.pyplot as plt

# Decision Tree confusion matrix
cm_tree = confusion_matrix(
    y_test,
    tree_pred,
    labels=["Approved", "Rejected"]
)

print("Decision Tree Confusion Matrix:")
print(cm_tree)

# Plot confusion matrix
display_tree = ConfusionMatrixDisplay(
    confusion_matrix=cm_tree,
    display_labels=["Approved", "Rejected"]
)

display_tree.plot(cmap="Greens")
plt.title("Decision Tree - Confusion Matrix")
plt.show()

# Classification report
print("\nDecision Tree Classification Report:")
print(classification_report(y_test, tree_pred))

#The Decision Tree correctly identified:
 #- 83 approved transactions.
 #- 72 rejected transactions.
#It incorrectly classified:
 #- 15 approved transactions as rejected.
 #- 30 rejected transactions as approved.
#Its rejection recall is 71%, slightly better than Logistic Regression's 68%.

#Interpretation: Logistic Regression is currently better overall, but Decision Tree identifies slightly more rejected transactions.

############################################################
# Lesson 8 — Random Forest Classifier
############################################################
from sklearn.ensemble import RandomForestClassifier

# Create Random Forest pipeline
rf_model = Pipeline(steps=[
    ("preprocessor", preprocessor),
    ("classifier", RandomForestClassifier(
        n_estimators=100,
        max_depth=5,
        random_state=42
    ))
])

# Train model
rf_model.fit(X_train, y_train)

# Make predictions
rf_pred = rf_model.predict(X_test)

# Calculate accuracy
rf_accuracy = accuracy_score(y_test, rf_pred)

print("Random Forest Accuracy:", rf_accuracy)
print("Random Forest Percentage:", rf_accuracy * 100)

# Compare actual and predicted results
comparison_RF = pd.DataFrame({
    "Actual_Status": y_test.values,
    "Predicted_Status_RF": rf_pred
})

print(comparison_RF.head(10))

############################################################
#Lesson 9 — Evaluate Random Forest
############################################################
from sklearn.metrics import (
    confusion_matrix,
    classification_report,
    ConfusionMatrixDisplay,
    roc_auc_score
)
import matplotlib.pyplot as plt

# Confusion matrix
cm_rf = confusion_matrix(
    y_test,
    rf_pred,
    labels=["Approved", "Rejected"]
)

print("Random Forest Confusion Matrix:")
print(cm_rf)

# Plot confusion matrix
display_rf = ConfusionMatrixDisplay(
    confusion_matrix=cm_rf,
    display_labels=["Approved", "Rejected"]
)

display_rf.plot(cmap="Oranges")
plt.title("Random Forest - Confusion Matrix")
plt.show()

# Classification report
print("\nRandom Forest Classification Report:")
print(classification_report(y_test, rf_pred))

# Calculate AUC for Rejected class
rf_probabilities = rf_model.predict_proba(X_test)

rejected_index_rf = list(
    rf_model.classes_
).index("Rejected")

rf_rejected_probability = rf_probabilities[
    :, rejected_index_rf
]

y_test_binary = (y_test == "Rejected").astype(int)

rf_auc = roc_auc_score(
    y_test_binary,
    rf_rejected_probability
)

print("Random Forest AUC:", rf_auc)

############################################################
#Recalculate all three models fairly
############################################################

# Retrain Logistic Regression
log_model.fit(X_train, y_train)
y_pred = log_model.predict(X_test)

# Retrain Decision Tree
tree_model.fit(X_train, y_train)
tree_pred = tree_model.predict(X_test)

# Retrain Random Forest
rf_model.fit(X_train, y_train)
rf_pred = rf_model.predict(X_test)

# Calculate accuracy for all models
from sklearn.metrics import accuracy_score

print("LOGISTIC REGRESSION:",
      accuracy_score(y_test, y_pred))

print("DECISION TREE:",
      accuracy_score(y_test, tree_pred))

print("RANDOM FOREST:",
      accuracy_score(y_test, rf_pred))
#Logistic Regression performs best on overall accuracy.
#Random Forest is close behind.
#Decision Tree has the lowest accuracy.
#More complex algorithms do not automatically produce better predictions.

############################################################
#Lesson 10 — Final evaluation of all three models
############################################################
from sklearn.metrics import (
    classification_report,
    roc_auc_score
)

# Collect model predictions
models = {
    "Logistic Regression": (log_model, y_pred),
    "Decision Tree": (tree_model, tree_pred),
    "Random Forest": (rf_model, rf_pred)
}

# Evaluate each model
for name, (model, predictions) in models.items():

    print("\n==============================")
    print(name)
    print("==============================")

    print(classification_report(y_test, predictions))

    # Calculate AUC for Rejected class
    probabilities = model.predict_proba(X_test)

    rejected_index = list(model.classes_).index("Rejected")

    rejected_prob = probabilities[:, rejected_index]

    y_binary = (y_test == "Rejected").astype(int)

    auc = roc_auc_score(y_binary, rejected_prob)

    print("AUC:", round(auc, 4))
    
#Logistic Regression model has:
#  - Precision = 87%: When it predicts Rejected, approximately 87% of those predictions are correct.
#  - Recall = 76%: It identifies approximately 76% of all transactions that were actually rejected.
#  - F1-score = 81%: A combined measure of precision and recall.

############################################################
#Hyperparameter tuning
############################################################
from sklearn.model_selection import GridSearchCV

# Define parameters to test
param_grid = {
    "classifier__C": [0.01, 0.1, 1, 10, 100],
    "classifier__class_weight": [None, "balanced"]
}

# Create Grid Search
grid_search = GridSearchCV(
    estimator=log_model,
    param_grid=param_grid,
    cv=5,
    scoring="roc_auc",
    n_jobs=-1
)

# Train and evaluate combinations
grid_search.fit(X_train, y_train)

# Display best parameters
print("Best Parameters:")
print(grid_search.best_params_)

print("Best Cross-Validation AUC:")
print(grid_search.best_score_)
#C = 1: The model uses a moderate level of regularization. C controls the 
#trade-off between fitting the training data and keeping the model simpler.

#class_weight = balanced: The model automatically adjusts class weights based 
#on their frequency. This can help when classes are imbalanced.

#Cross-validation AUC = 0.9017: Across the five validation folds, the best 
#configuration achieved an average AUC of approximately 0.902.

############################################################
#Evaluate the tuned model on the test dataset
############################################################

# Get the best model
best_log_model = grid_search.best_estimator_

# Predict test outcomes
best_pred = best_log_model.predict(X_test)

# Predict probabilities for Rejected
best_probabilities = best_log_model.predict_proba(X_test)

rejected_index = list(best_log_model.classes_).index("Rejected")

best_rejected_prob = best_probabilities[:, rejected_index]

# Convert actual labels into binary values
y_test_binary = (y_test == "Rejected").astype(int)

# Evaluate the tuned model
from sklearn.metrics import (
    accuracy_score,
    classification_report,
    roc_auc_score,
    confusion_matrix
)

print("Tuned Logistic Regression Accuracy:")
print(accuracy_score(y_test, best_pred))

print("\nClassification Report:")
print(classification_report(y_test, best_pred))

print("\nConfusion Matrix:")
print(confusion_matrix(y_test, best_pred))

print("\nTuned Logistic Regression AUC:")
print(roc_auc_score(y_test_binary, best_rejected_prob))

############################################################
#Classification threshold optimization
############################################################

from sklearn.metrics import (
    accuracy_score,
    precision_score,
    recall_score,
    f1_score
)

# Test different classification thresholds
thresholds = [0.30, 0.40, 0.50, 0.60, 0.70]

for threshold in thresholds:

    predictions = (
        best_rejected_prob >= threshold
    )

    print("\nThreshold:", threshold)

    print("Accuracy:",
          round(accuracy_score(y_test_binary, predictions), 3))

    print("Rejected Precision:",
          round(precision_score(y_test_binary, predictions), 3))

    print("Rejected Recall:",
          round(recall_score(y_test_binary, predictions), 3))

    print("Rejected F1:",
          round(f1_score(y_test_binary, predictions), 3))

