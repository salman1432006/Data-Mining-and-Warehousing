import csv
import json
import os
from datetime import datetime
import psycopg2
DB_CONFIG = {
    "host": "localhost",
    "database": "Retail_ETL",
    "user": "postgres",
    "password": "Azhan@2002",
    "port": 5432
}

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_DIR = os.path.join(BASE_DIR, "data")

CUSTOMER_FILE = os.path.join(DATA_DIR, "customers.csv")
PRODUCT_FILE = os.path.join(DATA_DIR, "products.json")
SALES_FILE = os.path.join(DATA_DIR, "sales.csv")
def extract_customers():

    customers = []

    with open(CUSTOMER_FILE, "r", encoding="utf-8") as file:

        reader = csv.DictReader(file)

        for row in reader:

            customers.append(row)

    print("Customer data extracted:", len(customers))

    return customers
def extract_products():

    with open(PRODUCT_FILE, "r", encoding="utf-8") as file:

        products = json.load(file)

    print("Product data extracted:", len(products))

    return products
def extract_sales():

    sales = []

    with open(SALES_FILE, "r", encoding="utf-8") as file:

        reader = csv.DictReader(file)

        for row in reader:

            sales.append(row)

    print("Sales data extracted:", len(sales))

    return sales
def transform_customers(customers):

    transformed = []

    for customer in customers:

        transformed.append({
            "customer_id": int(customer["customer_id"]),
            "customer_name": customer["customer_name"].strip(),
            "city": customer["city"].strip(),
            "state": customer["state"].strip()
        })

    return transformed
def transform_products(products):

    transformed = []

    for product in products:

        transformed.append({
            "product_id": int(product["product_id"]),
            "product_name": product["product_name"].strip(),
            "category": product["category"].strip(),
            "price": float(product["price"])
        })

    return transformed
def transform_sales(sales):

    transformed = []

    seen_transactions = set()

    for sale in sales:

        transaction_id = int(sale["transaction_id"])

        if transaction_id in seen_transactions:
            continue

        seen_transactions.add(transaction_id)

        sale_date = datetime.strptime(
            sale["sale_date"], "%Y-%m-%d"
        ).date()

        quantity = int(sale["quantity"])

        unit_price = float(sale["unit_price"])

        if quantity <= 0 or unit_price < 0:
            raise ValueError("Invalid sales quantity or price")

        sales_amount = quantity * unit_price

        transformed.append({
            "transaction_id": transaction_id,
            "sale_date": sale_date,
            "customer_id": int(sale["customer_id"]),
            "product_id": int(sale["product_id"]),
            "quantity": quantity,
            "unit_price": unit_price,
            "sales_amount": sales_amount
        })

    return transformed
def create_tables(connection):

    cursor = connection.cursor()

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS customers (
            customer_id INT PRIMARY KEY,
            customer_name VARCHAR(100),
            city VARCHAR(50),
            state VARCHAR(50)
        );
    """)

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS products (
            product_id INT PRIMARY KEY,
            product_name VARCHAR(100),
            category VARCHAR(50),
            price NUMERIC(12,2)
        );
    """)

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS sales (
            transaction_id INT PRIMARY KEY,
            sale_date DATE,
            customer_id INT REFERENCES customers(customer_id),
            product_id INT REFERENCES products(product_id),
            quantity INT,
            unit_price NUMERIC(12,2),
            sales_amount NUMERIC(14,2)
        );
    """)

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS staging_sales (
            transaction_id INT PRIMARY KEY,
            sale_date DATE,
            customer_id INT,
            product_id INT,
            quantity INT,
            unit_price NUMERIC(12,2),
            sales_amount NUMERIC(14,2)
        );
    """)

    connection.commit()

    cursor.close()

    print("PostgreSQL tables created successfully")
def load_customers(connection, customers):

    cursor = connection.cursor()

    for customer in customers:

        cursor.execute("""
            INSERT INTO customers
            (customer_id, customer_name, city, state)
            VALUES (%s, %s, %s, %s)

            ON CONFLICT (customer_id)
            DO UPDATE SET
                customer_name = EXCLUDED.customer_name,
                city = EXCLUDED.city,
                state = EXCLUDED.state;
        """, (
            customer["customer_id"],
            customer["customer_name"],
            customer["city"],
            customer["state"]
        ))

    connection.commit()

    cursor.close()

    print("Customer data loaded successfully")

def load_products(connection, products):

    cursor = connection.cursor()

    for product in products:

        cursor.execute("""
            INSERT INTO products
            (product_id, product_name, category, price)
            VALUES (%s, %s, %s, %s)

            ON CONFLICT (product_id)
            DO UPDATE SET
                product_name = EXCLUDED.product_name,
                category = EXCLUDED.category,
                price = EXCLUDED.price;
        """, (
            product["product_id"],
            product["product_name"],
            product["category"],
            product["price"]
        ))

    connection.commit()

    cursor.close()

    print("Product data loaded successfully")
def load_staging_sales(connection, sales):

    cursor=connection.cursor()

    for sale in sales:

        cursor.execute("""
            INSERT INTO staging_sales
            (transaction_id, sale_date, customer_id,
             product_id, quantity, unit_price, sales_amount)
            VALUES (%s, %s, %s, %s, %s, %s, %s)

            ON CONFLICT (transaction_id)
            DO UPDATE SET
                sale_date = EXCLUDED.sale_date,
                customer_id = EXCLUDED.customer_id,
                product_id = EXCLUDED.product_id,
                quantity = EXCLUDED.quantity,
                unit_price = EXCLUDED.unit_price,
                sales_amount = EXCLUDED.sales_amount;
        """, (
            sale["transaction_id"],
            sale["sale_date"],
            sale["customer_id"],
            sale["product_id"],
            sale["quantity"],
            sale["unit_price"],
            sale["sales_amount"]
        ))

    connection.commit()

    cursor.close()

    print("Sales data loaded into staging table")
def load_sales(connection):

    cursor = connection.cursor()

    cursor.execute("""
        INSERT INTO sales
        (transaction_id, sale_date, customer_id,
         product_id, quantity, unit_price, sales_amount)

        SELECT
            transaction_id,
            sale_date,
            customer_id,
            product_id,
            quantity,
            unit_price,
            sales_amount

        FROM staging_sales

        ON CONFLICT (transaction_id)
        DO UPDATE SET
            sale_date = EXCLUDED.sale_date,
            customer_id = EXCLUDED.customer_id,
            product_id = EXCLUDED.product_id,
            quantity = EXCLUDED.quantity,
            unit_price = EXCLUDED.unit_price,
            sales_amount = EXCLUDED.sales_amount;
    """)

    connection.commit()

    cursor.close()

    print("Sales data loaded successfully")
def main():

    connection = None

    try:

        print("ETL PROCESS STARTED")

        customers = extract_customers()
        products = extract_products()
        sales = extract_sales()

        customers = transform_customers(customers)
        products = transform_products(products)
        sales = transform_sales(sales)

        connection = psycopg2.connect(**DB_CONFIG)

        create_tables(connection)

        load_customers(connection, customers)

        load_products(connection, products)

        load_staging_sales(connection, sales)

        load_sales(connection)

        print("ETL PROCESS COMPLETED SUCCESSFULLY")

    except Exception as error:

        if connection is not None:
            connection.rollback()

        print("ETL ERROR:", error)

    finally:

        if connection is not None:
            connection.close()


if __name__ == "__main__":

    main()
