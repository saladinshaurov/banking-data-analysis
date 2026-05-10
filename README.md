# Banking Data and Risk Analysis

This project analyzes a banking customer portfolio to identify risk exposure, customer value, profitability patterns, and deposit growth opportunities. The analysis combines Python-based exploratory data analysis with SQL queries designed to answer business questions relevant to banking, customer segmentation, and credit risk monitoring.

## Project Objectives

- Assess customer portfolio composition across demographics, nationality, occupation, loyalty classification, and income band.
- Measure asset and liability concentration across customer groups.
- Identify higher-risk segments using loan balances, deposits, savings, and risk weighting.
- Evaluate customer profitability and relationship value.
- Highlight cross-sell and deposit growth opportunities for targeted banking strategies.

## Repository Structure

```text
.
├── analysis-queries.sql       # SQL business questions and portfolio analysis queries
├── data/
│   └── banking.csv            # Banking customer dataset
├── notebooks/
│   └── analysis.ipynb         # Python EDA, cleaning, visualization, and MySQL loading workflow
└── README.md                  # Project documentation
```

## Dataset Overview

The dataset contains customer-level banking information, including:

- Customer profile fields: `client_id`, `name`, `age`, `nationality`, `occupation`, `genderid`
- Relationship fields: `joined_bank`, `banking_contact`, `loyalty_classification`, `fee_structure`
- Asset balances: `bank_deposits`, `checking_accounts`, `saving_accounts`, `foreign_currency_account`, `superannuation_savings`
- Liability balances: `bank_loans`, `credit_card_balance`, `business_lending`
- Risk and segmentation fields: `risk_weighting`, `properties_owned`, `brid`, `iaid`

The notebook also creates an `income_band` feature from `estimated_income`:

- `low`: income below 100,000
- `med`: income from 100,000 to below 300,000
- `high`: income of 300,000 or above

## Analysis Workflow

1. Load the banking CSV dataset into a pandas DataFrame.
2. Standardize column names by converting them to lowercase and replacing spaces with underscores.
3. Create derived segmentation fields such as `income_band`.
4. Explore categorical and numerical distributions using pandas, matplotlib, and seaborn.
5. Review relationships between quantitative fields using a correlation heatmap.
6. Load the cleaned dataset into a MySQL table named `clients`.
7. Run SQL queries to answer portfolio, profitability, lending, and risk questions.

## Business Questions Covered

The SQL file answers the following questions:

1. Which gender contributes the highest total assets and liabilities to the bank portfolio?
2. Which nationality generates the highest average client profitability based on deposits, lending, and estimated income?
3. Which client segments have the highest loan-to-deposit ratio and may indicate higher credit exposure?
4. Among high-income clients, which loyalty classification has the highest average relationship balance?
5. Which occupations have the highest average credit card utilization relative to estimated income?
6. Which risk weighting categories contain clients with high bank loans but low savings and deposit balances?
7. Which nationality and income band combinations represent the most valuable customer segments by total assets?
8. Which loyalty classification has the strongest cross-sell potential based on average number of credit cards and account balances?
9. Which client groups have high estimated income but low bank deposits, suggesting deposit growth opportunity?
10. Which occupations contribute the most to total lending exposure?

## Tools and Technologies

- Python
- pandas
- NumPy
- matplotlib
- seaborn
- MySQL
- SQLAlchemy
- PyMySQL
- mysql-connector-python
- Jupyter Notebook

## Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd banking-data-analysis
```

### 2. Install Python Dependencies

```bash
pip install pandas numpy matplotlib seaborn sqlalchemy pymysql mysql-connector-python
```

### 3. Start MySQL

Make sure MySQL is running locally. The notebook currently uses the following connection settings:

```text
host: localhost
port: 3306
user: root
password: root
database: banking_case
```

Update these values in the notebook if your local MySQL credentials are different.

### 4. Create the Database

Run the first lines in `analysis-queries.sql` or create the database manually:

```sql
CREATE DATABASE banking_case;
USE banking_case;
```

### 5. Load the Data

Open `notebooks/analysis.ipynb` and run the cells that:

- Read `data/banking.csv`
- Clean the column names
- Create `income_band`
- Write the DataFrame to MySQL as the `clients` table

### 6. Run the SQL Analysis

After the `clients` table is created, execute the queries in `analysis-queries.sql`.

## Key Analytical Metrics

- **Total assets**: bank deposits, checking accounts, saving accounts, foreign currency account, and superannuation savings.
- **Total liabilities or lending exposure**: bank loans, credit card balance, and business lending.
- **Loan-to-deposit ratio**: total lending divided by total deposit and savings balances.
- **Cross-sell score**: average account balances divided by average number of credit cards.
- **Deposit opportunity gap**: estimated income minus bank deposits for customers with high income and low deposit balances.

## Notes

- The dataset appears to be prepared for portfolio analysis and educational/business intelligence use.
- The SQL queries assume the cleaned column names generated in the notebook, such as `bank_deposits`, `estimated_income`, and `risk_weighting`.
- The project is focused on descriptive analytics rather than predictive modeling.

## Future Improvements

- Add automated data validation checks before loading to MySQL.
- Create a dashboard for portfolio and risk monitoring.
- Add predictive modeling for credit risk or deposit growth propensity.
- Export SQL results into summary tables for reporting.
- Add visualizations for the SQL-driven business questions.
