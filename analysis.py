"""Sales Analytics Dashboard - Python analysis by Vinay Nelluri."""
import pandas as pd

df = pd.read_csv("data/sales_data.csv", parse_dates=["order_date"])
print("Total orders:", len(df))
print("Total revenue: Rs", round(df["revenue"].sum(), 2))
print("Total profit: Rs", round(df["profit"].sum(), 2))
print("\nRevenue by category:")
print(df.groupby("category")[["revenue", "profit"]].sum().sort_values("revenue", ascending=False))
print("\nRevenue by region:")
print(df.groupby("region")[["revenue", "profit"]].sum().sort_values("revenue", ascending=False))
print("\nTop products:")
print(df.groupby("product")["revenue"].sum().sort_values(ascending=False).head(10))
