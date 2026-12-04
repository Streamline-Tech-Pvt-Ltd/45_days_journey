# Problem 3: Word Frequency Counter

# Question: Take a sentence as input and print how many times each word appears. Treat words case-insensitively and ignore punctuation like . and ,.

sentence = input("Enter a sentence: ")
sentence = sentence.lower()
sentence = sentence.replace(".", "")
sentence = sentence.replace(",", "")

words = sentence.split()

word_count = {}
for word in words:
    if word in word_count:
        word_count[word] += 1
    else:
        word_count[word] = 1

for word, count in word_count.items():
    print(word, ":", count)