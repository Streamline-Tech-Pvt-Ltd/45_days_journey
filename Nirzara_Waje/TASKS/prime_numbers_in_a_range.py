# Problem 4: Prime Numbers in a Range

# Question: Take a start and end number from the user. Print all prime numbers in that range and also print their sum.

start = int(input("Enter the start number: "))
end = int(input("Enter the end number: "))

def is_prime(num):
    if num < 2:
        return False
    for i in range(2, int(num**0.5) + 1):
        if num % i == 0:
            return False
    return True