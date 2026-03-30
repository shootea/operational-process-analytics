import pandas as pd
import random
from faker import Faker
from datetime import timedelta

fake = Faker()

num_customers = 300
num_orders = 1000

# Generate Customers Tables

customers = []

for i in range (1, num_customers + 1):
    
    customers.append({
        "customer_id" : f"C{i}",
        "customer_name" : fake.name(),
        "city" : fake.city(),
        "signup_date" : fake.date_between(start_date ="-2y",end_date="today")
    })

customers_df = pd.DataFrame(customers)

# Generate Orders Tables

orders=[]

for i in range (1, num_orders +1):
    order_date = fake.date_between(start_date ="-90d", end_date="today")
    payment_date = order_date + timedelta(days = random.randint(0,1))
    orders.append({
        "order_id": f"O{i}",
        "customer_id" : f"C{random.randint(1,num_customers)}",
        "order_date" : order_date,
        "payment_date" : payment_date,
        "order_amount" : random.randint(500,10000)
    })

orders_df = pd.DataFrame(orders)

# Generate Fulfillment Table

warehouses = ["Nagpur_WH","Mumbai_WH","Delhi_WH","Banglore_WH"]

fulfillment = []

for row in orders_df.itertuples():
    pack_date = row.payment_date +timedelta(days = random.randint(1,2))
    ship_date = pack_date + timedelta(days = random.randint(1,2))
    delivery_date = ship_date + timedelta(days = random.randint(2,5))

    fulfillment.append({
        "order_id" : row.order_id,
        "warehouses" : random.choice(warehouses),
        "pack_date" : pack_date,
        "ship_date" : ship_date,
        "delivery_date" : delivery_date,
        "order_status" : "Delivered"
    })

fulfillment_df = pd.DataFrame(fulfillment)

# Save Data

customers_df.to_csv("data/raw/customers.csv",index=False)
orders_df.to_csv("data/raw/orders.csv", index=False)
fulfillment_df.to_csv("data/raw/order_fulfillment.csv", index=False)

print("Dataset Generated Successfully")
