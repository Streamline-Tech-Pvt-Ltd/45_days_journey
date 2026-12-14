# Problem 4: Bank Account using OOP

# Question: Create a BankAccount class with:

# Attributes: name, balance
# Methods: deposit(amount), withdraw(amount), show_balance()
# Withdrawal should not be allowed if the balance is insufficient.
# Hover over a message to pin it


class BankAccount:
    def __init__(user, name, balance):
        user.name = name
        user.balance = balance

    def deposit(user, amount):
        if amount > 0:
            user.balance += amount
            print(f"new balance after deposit: {user.balance}")

    def withdraw(user, amount):
        if user.balance >= amount:
            user.balance -= amount
            print(f"new balance after withdrawal: {user.balance}")
        else:
            print("Insufficient balance")

    def show_balance(user):
        print(f"Current balance: {user.balance}")

account = BankAccount("Darshan", 1000)
account.show_balance()  
account.deposit(500)    
account.withdraw(300)   

