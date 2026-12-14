start = int(input("Enter start number: "))
end = int(input("Enter end number: "))

total_sum = 0
print("Prime numbers:")

for num in range(start, end + 1):
    if num > 1:
        is_prime = True
        for i in range(2, num):
            if num % i == 0:
                is_prime = False
                break
        if is_prime:
            print(num, end=" ")
            total_sum = total_sum + num

print("\nSum of prime numbers:", total_sum)