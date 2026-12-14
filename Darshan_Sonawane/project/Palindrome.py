# Problem 2: Palindrome & Vowel Counter

# Question: Take a string as input. Check whether it is a palindrome (ignoring case and spaces) and count the number of vowels in it.

s = input("Enter a string: ")

s = s.lower()
s = s.replace(" ", "")

if s == s[::-1]:
    print("Palindrome")
else:
    print("Not Palindrome")

count = 0

for i in s:
    if i in "aeiou":
        count += 1

print("Vowel count:", count)

