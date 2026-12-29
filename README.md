# Bank Customer Churn & Retention Analysis
Python, Pandas, SQL (SQLite), Matplotlib and Seaborn analysis of 10,000 bank customers.

## Run
    pip install -r requirements.txt
    cd notebooks
    jupyter nbconvert --to notebook --execute --inplace 01_data_exploration.ipynb 02_data_cleaning.ipynb 03_customer_analysis.ipynb

## Results
20.37% churn overall; Germany 32.44%; ages 50-59 56.04%. See `outputs/report.md`.
