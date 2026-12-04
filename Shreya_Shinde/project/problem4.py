#Problem 4: Prime Numbers in a Range
#Question: Take a start and end number from the user. Print all prime numbers in that range and also print their sum.

start = int(input(f"Enter the start number: "))
end = int(input(f"Enter the end number: "))

total = 0 

for num in range(start, end + 1):
    if num > 1:
        for i in range(2,num):
            if num % i == 0:
                break
        else:
            print(num)  
            total += num

print("Sum of prime numbers:", total)


