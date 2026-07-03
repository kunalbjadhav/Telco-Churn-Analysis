import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt


df = pd.read_csv("C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/WA_Fn-UseC_-Telco-Customer-Churn.csv")

print(df.shape)
print(df.head())

 ### Check for missing values

print(df.isnull().sum())

# Convert TotalCharges to numeric (turns blanks into NaN)
df['TotalCharges'] = pd.to_numeric(df['TotalCharges'], errors='coerce')

# Fill missing values with median (no inplace warning)
df['TotalCharges'] = df['TotalCharges'].fillna(df['TotalCharges'].median())
print(df['TotalCharges'].isnull().sum())   # should be 0
print(df[['MonthlyCharges','TotalCharges']].head())

print(df['Churn'].value_counts())  ## Churn Distribution

print(df.groupby('Churn')['tenure'].mean()) ## Average Tenure by Churn

print(df.groupby(['gender','Churn']).size()) ## Churn by Gender

print(df.groupby(['Contract','Churn']).size()) ## Churn by Contract Type

print(df.groupby('Churn')['MonthlyCharges'].mean()) ## Churn vs Monthly Charges

## visualization part  
# Churn distribution
sns.countplot(x='Churn', data=df)
plt.title("Customer Churn Distribution")
plt.show()

##Monthly Charges vs Churn
sns.boxplot(x='Churn', y='MonthlyCharges', data=df)
plt.title("Monthly Charges vs Churn")
plt.show()

##Tenure vs Churn
sns.histplot(data=df, x='tenure', hue='Churn', multiple='stack', bins=30)
plt.title("Tenure Distribution by Churn")
plt.show()

##Contract Type vs Churn
sns.countplot(x='Contract', hue='Churn', data=df)
plt.title("Churn by Contract Type")
plt.show()






