from crud_operations import add_customer, get_products, create_order_fast, export_sales_report

def main_menu():
    while True:
        print("\n--- SALE MANAGEMENT SYSTEM ---")
        print("1. View product list")
        print("2. Add new customer")
        print("3. Create quick order")
        print("4. Export revenue report")
        print("0. Exit")

        choice = input("Select feature (0-4): ")

        if choice == '1':
            print(get_products())

        elif choice == '2':
            name  = input("Customer's name: ")
            addr  = input("Address: ")
            phone = input("Phone number: ")
            add_customer(name, addr, phone)

        elif choice == '3':
            try:                               
                c_id  = int(input("Customer ID: "))
                p_id  = int(input("Product ID: "))
                qty   = int(input("Quantity: "))
                price = float(input("Price: "))
                create_order_fast(c_id, p_id, qty, price)
            except ValueError:
                print("Invalid input! Please enter numbers only.")

        elif choice == '4':
            export_sales_report()

        elif choice == '0':
            print("Goodbye!")
            break

        else:
            print("Selection is not valid!")

if __name__ == "__main__":
    main_menu()