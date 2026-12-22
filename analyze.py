"""Run each query, save results to outputs/, and draw one chart."""
import sqlite3, pathlib, re, pandas as pd, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
con = sqlite3.connect("olist.db"); out = pathlib.Path("outputs"); out.mkdir(exist_ok=True)
res = {}
for block in re.split(r"-- name: ", pathlib.Path("sql/02_analysis.sql").read_text())[1:]:
    name, sql = block.split("\n", 1)
    res[name] = pd.read_sql(sql.strip().rstrip(";"), con)
    res[name].to_csv(out / f"{name}.csv", index=False)
pd.read_sql("SELECT * FROM order_delivery", con).to_csv(out / "powerbi_orders.csv", index=False)
ax = res["by_delay"].plot.bar(x="delay_bucket", y="avg_score", legend=False, rot=0)
ax.set(title="Average review score by delivery delay", xlabel="", ylabel="Score (1-5)")
ax.bar_label(ax.containers[0]); plt.tight_layout(); plt.savefig(out / "delay_vs_score.png", dpi=150)
for k, v in res.items():
    print("==", k, len(v)); print(v.head(10).to_string(index=False))
