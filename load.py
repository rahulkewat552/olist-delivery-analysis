"""Load the Olist CSVs (in ./data) into olist.db, then build the views."""
import sqlite3, pathlib, pandas as pd
con = sqlite3.connect("olist.db")
for name in ["orders", "order_reviews", "order_items", "customers", "sellers", "products"]:
    pd.read_csv(f"data/olist_{name}_dataset.csv").to_sql(name, con, if_exists="replace", index=False)
con.executescript(pathlib.Path("sql/01_model.sql").read_text())
con.commit()
