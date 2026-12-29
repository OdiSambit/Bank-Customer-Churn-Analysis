# Bank Customer Churn & Retention Analysis

## Introduction
This project finds which customer groups leave a bank and suggests retention actions.

## Dataset
10,000 records, 13 columns, public churn modelling data (copy from the YBI Foundation GitHub dataset repository). The target is named `Churn` in this copy and renamed `Exited`.

## Data quality and cleaning
No missing values, duplicate rows or duplicate IDs. See `cleaning_report.csv` for range checks. Column names were standardized. Zero balances were kept and grouped separately. The raw file is unchanged.

## SQL analysis
16 queries in `sql/business_queries.sql`; results are shown in notebook 03 and cross-checked with Pandas.

## Visualizations
![1_churn_distribution](charts/1_churn_distribution.png)

About one in five customers left.

![2_churn_by_age](charts/2_churn_by_age.png)

Churn rises to a peak at 50-59, then falls.

![3_churn_by_geography](charts/3_churn_by_geography.png)

Germany is well above France and Spain.

![4_balance_vs_churn](charts/4_balance_vs_churn.png)

Churned customers have a higher median balance.

![5_credit_score](charts/5_credit_score.png)

Median scores differ little: 646 churned, 653 retained.

![6_activity_vs_churn](charts/6_activity_vs_churn.png)

Inactive members churn more.

## Findings and recommendations
Overall churn: 2,037 of 10,000 (20.37%). These are associations, not proven causes.

### Findings
1. Germany's churn is 32.44%, about twice France (16.15%) and Spain (16.67%).
2. Ages 50-59 churn most (56.04%), against 7.56% for ages 18-29.
3. Inactive members churn at 26.85%, active members at 14.27%.
4. Two-product customers churn least (7.58%). Three products: 82.71%; four: 100% (only 60 customers).
5. Female customers churn at 25.07%, male at 16.46%.
6. Churned customers have a higher median balance (109,349 vs 92,073).

### Recommendations (test each with a control group)
1. Contact retained, inactive German customers aged 40-59 first. This segment's historical churn is 60.89% (560 customers).
2. Review why customers with 3+ products leave before cross-selling further.
3. Run a re-engagement campaign for inactive members.
4. Within a risk segment, prioritise higher balances.

## Limitations
A single snapshot with no dates or reasons for leaving, so it cannot show cause or timing. Some groups are small.

## Conclusion
Age, geography, activity and product count separate churn most clearly; credit score shows little difference.
