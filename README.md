# PayGuard — Financial Fraud Detection System

A MySQL-based financial fraud detection project that uses relational database design, advanced SQL queries, and rule-based analytics to identify suspicious financial transaction patterns.

## Project Overview

PayGuard simulates a financial transaction monitoring system designed to detect potentially suspicious activities, generate risk-based alerts, and evaluate detection performance against synthetic fraud labels.

The project demonstrates how SQL can be applied to financial data analysis and fraud monitoring.

## Key Features

- Relational database with seven interconnected tables.
- 2,000 synthetic financial transactions.
- Support for deposits, withdrawals, and transfers.
- Six active rule-based fraud detection rules.
- Automated fraud alerts with risk classifications and explanations.
- Customer and account risk profiling.
- Transaction trend and geographical analysis.
- Advanced SQL analysis using CTEs, subqueries, and window functions.
- Fraud detection performance evaluation.

## Database Structure

| Table | Description |
|---|---|
| customers | Customer information |
| accounts | Account information and balances |
| merchants | Merchant details |
| locations | Transaction locations and coordinates |
| transactions | Financial transaction records |
| fraud_alerts | Fraud detection alerts |
| investigations | Investigation tracking and history |

## Fraud Detection Rules

| Rule | Purpose |
|---|---|
| HIGH_AMOUNT | Detects transactions exceeding ₹100,000 |
| RAPID_ACTIVITY | Detects unusually frequent transactions |
| REPEATED_FAILURES | Detects repeated failed transactions |
| REPEATED_TRANSFERS | Detects repeated transfers between accounts |
| UNUSUAL_SPENDING | Detects unusually large outgoing transactions |
| GEO_TRAVEL_SPEED | Detects geographically implausible transaction sequences |

## Technologies Used

- MySQL
- MySQL Workbench
- SQL
- GitHub

## SQL Concepts Demonstrated

- Joins and aggregate functions
- GROUP BY and HAVING
- Subqueries and CTEs
- Window functions (LAG, DENSE_RANK)
- Date and time analysis
- Self-joins
- Conditional logic
- Fraud detection and performance evaluation

## Detection Performance

Evaluation on the synthetic dataset:

| Metric | Result |
|---|---:|
| Total Transactions | 2,000 |
| True Positives | 19 |
| False Positives | 0 |
| False Negatives | 5 |
| True Negatives | 1,976 |
| Precision | 100% |
| Recall | 79.17% |
| Accuracy | 99.75% |

**Note:** These results reflect a deliberately constructed synthetic dataset. They should not be interpreted as real-world fraud detection performance.

## Project Structure

```text
PayGuard-Financial-Fraud-Detection/
│
├── README.md
├── payguard_database.sql
├── payguard.mwb
├── payguard_er_diagram.png
│
├── SQL_Scripts/
│   ├── payguard_full_analysis.sql
│   └── fraud_detection_rules.sql
│
└── Documentation/
    └── Final_Project_Report.md
```

## Limitations

- Uses synthetic financial data.
- Detection is based on predefined rules and thresholds.
- Does not implement real-time banking integration.
- Not a production-ready financial fraud detection platform.

## Future Scope

- Java and Spring Boot backend.
- REST API integration.
- Interactive fraud monitoring dashboard.
- Real-time transaction alerts.
- Authentication and role-based access.
- Enhanced fraud detection models.

## Author's Note

PayGuard was developed as a hands-on SQL portfolio project to demonstrate relational database design, advanced SQL querying, financial data analysis, and rule-based fraud detection.

