# Problem 4: Prime Numbers in a Range

# Question: Take a start and end number from the user. Print all prime numbers in that range and also print their sum

start = int(input("Enter start: "))
end = int(input("Enter end: "))

total = 0

for n in range(start, end + 1):
    if n > 1:
        for i in range(2, n):
            if n % i == 0:
                break
        else:
            print(n)
            total += n

print("Sum of prime numbers =", total)