import pandas as pd

# load data
df = pd.read_csv("data/orders.csv")

# revenue
print("Total revenue:", df["Sales"].sum())

# profit
print("Total profit:", df["Profit"].sum())

# region sales
print(df.groupby("Region")["Sales"].sum())

# monthly trend
df["Order_Date"] = pd.to_datetime(df["Order_Date"])
monthly = df.groupby(df["Order_Date"].dt.month)["Sales"].sum()

print(monthly)