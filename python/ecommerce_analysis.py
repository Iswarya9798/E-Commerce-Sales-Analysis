from pathlib import Path
import pandas as pd
ROOT=Path(__file__).resolve().parent.parent; DATA=ROOT/"data"; REPORTS=ROOT/"reports"; REPORTS.mkdir(exist_ok=True)
raw=pd.read_csv(DATA/"raw_ecommerce_sales.csv")
df=raw.drop_duplicates(keep="first").copy()
def parse_date(v):
    for fmt in ("%Y-%m-%d","%d/%m/%Y","%Y/%m/%d","%d-%b-%Y","%d-%b-%y"):
        try: return pd.to_datetime(v,format=fmt)
        except (ValueError,TypeError): pass
    return pd.NaT
df["Order_Date"]=df["Order_Date"].apply(parse_date)
df["Clean_Customer_Name"]=df["Customer_Name"].astype("string").str.strip().replace("",pd.NA)
city_map={"bangalore":"Bengaluru","bengaluru":"Bengaluru","chennai":"Chennai","coimbatore":"Coimbatore","madurai":"Madurai"}
df["Clean_City"]=df["City"].astype("string").str.strip().str.lower().map(city_map)
df["Clean_Product"]=df["Product"].astype("string").str.strip().str.title()
df["Quantity"]=pd.to_numeric(df["Quantity"],errors="coerce"); df["Unit_Price"]=pd.to_numeric(df["Unit_Price"],errors="coerce")
df["Revenue"]=df["Quantity"]*df["Unit_Price"]; df["Revenue_Status"]=df["Revenue"].notna().map({True:"Complete",False:"Pending input"})
kpis=pd.DataFrame([["Raw source rows",len(raw)],["Cleaned transactions",len(df)],["Complete revenue orders",int(df.Revenue.count())],["Total units",float(df.Quantity.sum())],["Total revenue (INR)",float(df.Revenue.sum())],["Average revenue per complete order (INR)",float(df.Revenue.mean())],["Duplicate rows removed",len(raw)-len(df)]],columns=["Metric","Value"])
df.to_csv(DATA/"cleaned_ecommerce_sales_from_python.csv",index=False); kpis.to_csv(REPORTS/"python_kpis.csv",index=False)
df.groupby("Clean_City",dropna=False).Revenue.sum().to_csv(REPORTS/"python_revenue_by_city.csv")
df.groupby("Clean_Product",dropna=False).Revenue.sum().to_csv(REPORTS/"python_revenue_by_product.csv")
print(kpis.to_string(index=False))
