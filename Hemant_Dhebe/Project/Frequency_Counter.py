# Problem 3: Word Frequency Counter

# Question: Take a sentence as input and print how many times each word appears. Treat words case-insensitively and ignore punctuation like . and ,.


s = input("Enter a sentence: ")

s = s.lower()
s = s.replace(",", " ")
s = s.replace(".", " ")

words = s.split()

for word in set(words):
    print(word, ":", words.count(word))

