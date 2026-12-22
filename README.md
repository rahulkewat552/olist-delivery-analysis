# Do late deliveries hurt customer ratings?
SQL (SQLite) + Python (Pandas, Matplotlib) analysis of the Olist e-commerce dataset (CC BY-NC-SA 4.0):
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

**Question:** Do late deliveries lower ratings, and where should fixes start?

**Findings (96,470 delivered orders):**
- Late orders average 2.26 stars vs 4.28 for on-time orders.
- Orders 8+ days late average 1.69 stars.
- Rio de Janeiro's late-delivery rate is 12.1%, against 6.8% overall (Sso Paulo: 4.5%).

**Recommendation:** start with carrier delays in Rio de Janeiro, then peak-period capacity and seller dispatch.

![chart](outputs/delay_vs_score.png)

See [findings and recommendations](RECOMMENDATION.md).

## Run
Put the dataset CSVs in `data/`, then:

    pip install pandas matplotlib
    python load.py
    python analyze.py
