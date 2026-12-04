class BankAccount:
    def __init__(self,name, balance=0):
        self.name = name
        self.balance = balance

    def deposit(self, amount):
        if amount > 0:
            self.balance += amount
            print('New Balance is', self.balance)
        else:
            print("Amount is not valid.")

    def withdraw(self, amount):
        if 0 < amount <= self.balance:
            self.balance -= amount
            print('New Balance is', self.balance)
        else:
            print("Insufficient Balance.")

    def show_balance(self):
        print('Current Balance is', self.balance)        

# Creating object
name = input("Enter Name: ")
balance = float(input("Enter Initial Balance: "))
acc = BankAccount(name, balance)

# Calling methods
acc.show_balance()

amount = float(input("Enter Deposit Amount: "))
acc.deposit(amount)

amount = float(input("Enter Withdrawal Amount: "))
acc.withdraw(amount)

acc.show_balance()
