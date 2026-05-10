CREATE DATABASE banking_case;

USE banking_case;
SHOW tables;

SELECT * FROM clients limit 5;

-- Q1: Which gender contributes the highest total assets and liabilities to the bank portfolio?

SELECT genderid, 
	ROUND(SUM(bank_deposits + 
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings),2) AS total_assets,
    ROUND(SUM(bank_loans +
    credit_card_balance +
    business_lending),2) AS total_liabilities
FROM clients
GROUP BY genderid;
    
-- Q2: Which nationality generates the highest average client profitability based on deposits, lending, and estimated income?

SELECT nationality, 
	ROUND(AVG(estimated_income), 2) AS avg_income,
    ROUND(AVG(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings),2) AS avg_deposits,
    ROUND(AVG(bank_loans +
    credit_card_balance +
    business_lending),2) AS avg_lending,
	ROUND(AVG(bank_deposits +
    business_lending +
    estimated_income),2) AS avg_profit
FROM clients
GROUP BY nationality
ORDER by avg_profit DESC
LIMIT 1;

-- Q3: Which client segments have the highest loan-to-deposit ratio, and could indicate higher credit exposure?

SELECT income_band,
	ROUND(SUM(bank_loans +
    credit_card_balance +
    business_lending) /
    SUM(bank_deposits +
    checking_accounts +
    saving_accounts +
    superannuation_savings +
    foreign_currency_account),2) AS ld_ratio
FROM clients
GROUP BY income_band
ORDER BY ld_ratio DESC;

-- Q4: Among high-income clients, which loyalty classification holds the highest average total relationship balance?

SELECT loyalty_classification,
	ROUND(AVG(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings +
    bank_loans +
    credit_card_balance +
    business_lending),2) AS total_rl_balance
FROM clients
WHERE income_band = "high"
GROUP BY loyalty_classification
ORDER BY total_rl_balance
LIMIT 1;

-- Q5: Which occupations have the highest average credit card utilization relative to estimated income?

SELECT occupation,
	ROUND(AVG(credit_card_balance /
    estimated_income),2) AS card_util
FROM clients
GROUP BY occupation
ORDER BY card_util DESC
LIMIT 5;

-- Q6: Which risk weighting categories contain clients with high bank loans but low savings and deposit balances?

SELECT risk_weighting,
	COUNT(*) AS client_count,
    ROUND(AVG(bank_loans),2) AS avg_bank_loans,
    ROUND(AVG(bank_deposits +
    saving_accounts),2) AS avg_deposit_savings,
    ROUND(SUM(bank_loans),2) AS total_bank_loans
FROM clients
WHERE bank_loans > (
	SELECT AVG(bank_loans)
    FROM clients
)
AND (bank_deposits + saving_accounts) < (
	SELECT AVG(bank_deposits + saving_accounts)
    FROM clients
)
GROUP BY risk_weighting
ORDER BY client_count DESC;

-- Q7: Which nationality and income band combinations represent the most valuable customer segments by total assets?

SELECT nationality,
	income_band,
    COUNT(*) AS client_count,
    ROUND(SUM(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings),2) AS total_assets,
    ROUND(AVG(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings),2) AS avg_assets
FROM clients
GROUP BY nationality,
	income_band
ORDER BY total_assets DESC;

-- Q8: Which loyalty classification has the strongest cross-sell potential based on average number of credit cards and account balances?

SELECT loyalty_classification,
	COUNT(*) AS client_count,
    ROUND(AVG(amount_of_credit_cards),2) AS avg_credit_cards,
    ROUND(AVG(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings),2) AS avg_account_balances,
    ROUND(AVG(bank_deposits +
    checking_accounts +
    saving_accounts +
    foreign_currency_account +
    superannuation_savings) /
    AVG(amount_of_credit_cards),2) AS cross_sell_score
FROM clients
GROUP BY loyalty_classification
ORDER BY cross_sell_score DESC
LIMIT 1;

-- Q9: Which client groups have high estimated income but low bank deposits, suggesting potential opportunity for deposit growth?

SELECT nationality,
	income_band,
    loyalty_classification,
    COUNT(*) AS client_count,
    ROUND(AVG(estimated_income),2) AS avg_income,
    ROUND(AVG(bank_deposits),2) AS avg_bank_deposits,
    ROUND(AVG(estimated_income - bank_deposits),2) AS avg_income_deposit_gap
FROM clients
WHERE estimated_income > (
	SELECT AVG(estimated_income)
    FROM clients
)
AND bank_deposits < (
	SELECT AVG(bank_deposits)
    FROM clients
)
GROUP BY nationality,
	income_band,
    loyalty_classification
ORDER BY avg_income_deposit_gap DESC,
	client_count DESC;

-- Q10: Which occupations contribute the most to total lending exposure when combining bank loans, credit card balances, and business lending?

SELECT occupation,
	ROUND(SUM(bank_loans +
    credit_card_balance +
    business_lending),2) AS total_lending
FROM clients
GROUP BY occupation
ORDER BY occupation DESC
LIMIT 5;
