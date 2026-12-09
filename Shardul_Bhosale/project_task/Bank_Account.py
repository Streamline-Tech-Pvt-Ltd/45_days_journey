class BankAccount:
    def __init__(self,name,balance):
        self.name=name
        self.balance=balance
        
    def deposit(self,amount):  
        self.balance=self.balance+amount
        print("Deposited:",amount)
        
    def withdraw(self,amount):
        if amount>self.balance:
            print("Insufficient balance")
        else:
            self.balance=self.balance-amount
            print("Withdrawn:",amount)
            
    def show_balance(self):
        print("Name:",self.name)
        print("Balance:",self.balance)
        
name=input("Enter name:")
balance=float(input("Enter initial balance:"))
account=BankAccount(name,balance)

account.deposit(1000)
account.withdraw(500)
account.withdraw(10000)
account.show_balance()