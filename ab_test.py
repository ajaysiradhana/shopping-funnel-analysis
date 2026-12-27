import pandas as pd
from statsmodels.stats.proportion import proportions_ztest

df = pd.read_csv("cookie_cats.csv")
print("Players per group:")
print(df["version"].value_counts())

for day in ["retention_1", "retention_7"]:
    result = df.groupby("version")[day].agg(["sum", "count", "mean"])
    _, p_value = proportions_ztest(result["sum"], result["count"])
    print(f"\n{day}")
    print((result["mean"] * 100).round(2))
    print("p-value:", round(p_value, 4))