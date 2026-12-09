start=int(input("Enter the starting number: "))
end=int(input("Enter the ending number: "))

total=0
for num in range(start, end+1):
    if num>1:
        is_prime=True
        for i in range(2,num):
            if num%i==0:
                is_prime=False
                break
        if is_prime==True:
            print(num)
            total=total+num
print("The sum of all prime numbers in the range is:", total)