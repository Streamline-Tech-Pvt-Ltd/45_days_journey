text = input("Enter a string: ")

# Convert to lowercase and remove spaces
clean_text = text.lower().replace(" ", "")

# Reverse the string and check palindrome
if clean_text == clean_text[::-1]:
    print("Palindrome: Yes")
else:
    print("Palindrome: No")

# Count vowels
vowels = "aeiouAEIOU"
count = 0
for ch in text:
    if ch in vowels:
        count = count + 1

print("Vowel count:", count)