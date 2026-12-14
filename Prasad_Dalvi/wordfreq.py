sentence = input("Enter a sentence: ")


sentence = sentence.lower()
for p in ".,!?;:":
    sentence = sentence.replace(p, "")

words = sentence.split()
counts = {}

for word in words:
    if word in counts:
        counts[word] = counts[word] + 1
    else:
        counts[word] = 1

for word in counts:
    print(word, ":", counts[word])