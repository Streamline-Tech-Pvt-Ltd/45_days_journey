class BankAccount:
    def __init__(self, name, balance=0):
        self.name = name
        self.balance = balance

    def deposit(self, amount):   
        self.balance += amount

    def withdraw(self, amount):
        if amount > self.balance:
            print("Insufficient balance")
        else:
            self.balance -= amount

    def show_balance(self):
        print("balance: ",self.balace)      
        print("name: ",self.name)

    account = BankAccount("Shreya", 1000)
    account.deposit(500)
    account.withdraw(100)
    account.show_balance()
