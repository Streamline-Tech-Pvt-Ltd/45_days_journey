class BankAccount:
    def __init__(self, name, balance):
        self.name = name
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount
        print("Deposited:", amount)

    def withdraw(self, amount):
        if amount > self.balance:
            print("Insufficient balance!")
        else:
            self.balance -= amount
            print("Withdrawn:", amount)

    def show_balance(self):
        print(self.name, "Balance:", self.balance)


acc = BankAccount("Prasad", 1000)
acc.deposit(500)
acc.withdraw(300)
acc.withdraw(2000)
acc.show_balance()