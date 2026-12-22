# Do late deliveries hurt customer ratings?
SQL (SQLite) + Python (Pandas, Matplotlib) analysis of the Olist e-commerce dataset (CC BY-NC-SA 4.0):
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

![chart](outputs/delay_vs_score.png)

See [findings and recommendations](RECOMMENDATION.md).

## Run
Put the dataset CSVs in `data/`, then:

    pip install pandas matplotlib
    python load.py
    python analyze.py
