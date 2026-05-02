from db_connection import get_connection
import pandas as pd
from datetime import datetime

# Step 1: Add more new customers
def add_customer(name, address, phone):
    conn = get_connection()
    if conn:
        cursor = conn.cursor()
        query = "INSERT INTO Customers (CustomerName, Address, PhoneNumber) VALUES (%s, %s, %s)"
        try:
            cursor.execute(query, (name, address, phone))
            conn.commit()
            print("Successfully added more customers!")
        except Exception as e:
            print(f"ERROR: {e}")
        finally:
            conn.close()  

# Step 2: Get product list (use Pandas lib)
def get_products():
    conn = get_connection()
    if conn:
        try:                                   
            query = "SELECT * FROM Products"
            df = pd.read_sql(query, conn)
            return df
        except Exception as e:
            print(f"ERROR: {e}")
            return None
        finally:
            conn.close()                       

# Step 3: Call Stored Procedure to create an order quickly
def create_order_fast(customer_id, product_id, quantity, price):
    conn = get_connection()
    if conn:
        cursor = conn.cursor()
        try:
            # Call Procedure in SQL
            cursor.callproc('CreateOrderBasic', (customer_id, product_id, quantity, price))
            conn.commit()
            print("Order created successfully! Stock automatically deducted.")
        except Exception as e:
            print(f"ERROR when create order: {e}")
        finally:
            conn.close()

# Step 4: Export report from VIEW to Excel
def export_sales_report():
    conn = get_connection()
    if conn:
        try:
            query = "SELECT * FROM v_Sales_Report"
            df = pd.read_sql(query, conn)
            filename = f"Sales_Report_{datetime.now().strftime('%Y%m%d_%H%M%S')}.xlsx"
            df.to_excel(filename, index=False)
            print(f"Successfully export report to file {filename}")
        except Exception as e:
            print(f"ERROR: {e}")
        finally:
            conn.close()                        