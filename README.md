# Telco Customer Churn Analytics

An analysis of 7,043 telecom customers to find where churn is highest, using Excel, SQL, Python and Power BI.

![Telco Churn Dashboard](Screenshots/Churn_Dashboard.png)

## Business question

Which customers are leaving, and who should the business try to keep?

## Key numbers

| Measure | Result |
|---|---|
| Customers | 7,043 |
| Churned | 1,869 |
| Retained | 5,174 |
| Churn rate | 26.54% |
| Average monthly charges | $64.76 |
| Average tenure | 32 months |

## Findings

| Group | Churn rate |
|---|---|
| Month-to-month contract | 42.71% |
| Two-year contract | 2.83% |
| First year with the company | 47.44% |
| Fiber optic internet | 41.89% |
| Electronic check payment | 45.29% |
| Senior citizens | 41.68% |
| Month-to-month, fiber optic, first year | 70.20% (643 of 916) |

## Risk segments

Each customer gets a score: month-to-month contract +2 (one year +1), tenure up to 12 months +2 (up to 24 months +1), monthly charges 80 or more +2 (50 or more +1).

| Segment | Score | Churn rate |
|---|---|---|
| High Risk | 5 or more | 59.06% |
| Medium Risk | 3 or 4 | 28.88% |
| Low Risk | below 3 | 4.28% |

The score was designed after looking at this data and has not been tested on new customers.

## Recommendations

1. Give new customers onboarding support and check-ins during the first year.
2. Offer benefits for moving from month-to-month to longer contracts.
3. Check service quality and pricing for fiber optic customers.
4. Look into why electronic check users leave more often.
5. Contact high-risk customers first.

## Tools

| Tool | Used for |
|---|---|
| Excel | Summary tables and charts with formulas |
| MySQL | Churn counts and rates by customer group |
| Python (pandas, NumPy, matplotlib, seaborn) | Cleaning and exploratory analysis |
| Power BI (DAX) | Interactive dashboard |

## Folders

| Folder | Contents |
|---|---|
| `Dataset` | Source data |
| `Excel` | Summary workbook |
| `SQL` | `database_setup.sql`, `data_cleaning.sql`, `business_analysis.sql` (run in this order) |
| `Python` | Notebook, requirements and findings chart |
| `PowerBI` | Dashboard file |
| `Screenshots` | Dashboard image |

## Limitations

This is a sample dataset from a single point in time. The results show patterns, not proof of why customers leave.

## Author

**Mekala Sanjana**
