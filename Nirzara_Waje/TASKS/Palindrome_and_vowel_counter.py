# Problem 2: Palindrome & Vowel Counter

# Question: Take a string as input. Check whether it is a palindrome (ignoring case and spaces) and count the number of vowels in it.

string = input("Enter a string: ")
string=string.lower()
string = string.replace(" ", "") 
reversed_string = string[::-1]

if string == reversed_string:
    print("The string is a palindrome.")
else:
    print("The string is not a palindrome.")

vowel_count = 0
vowels = "aeiou"
for i in string:
    if i in vowels:
        vowel_count += 1

print("Number of vowels in the string:", vowel_count)