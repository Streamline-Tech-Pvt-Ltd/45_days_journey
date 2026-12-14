s=input("Enter a string:")
s=s.lower()
s=s.replace(" ","")

if s==s[::-1]:
    print("The string is a palindrome.")
else:
    print("The string is not a palindrome.")

count=0
for ch in s:
    if ch=='a' or ch=='e' or ch=='i' or ch=='o' or ch=='u':
        count=count+1

print("The number of vowels in the string is:", count)