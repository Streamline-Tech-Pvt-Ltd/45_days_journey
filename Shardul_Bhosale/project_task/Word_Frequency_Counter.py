sentence=input("Enter a sentence: ")
sentence=sentence.lower()
sentence=sentence.replace(".","")
sentence=sentence.replace(",","")

words=sentence.split()

for word in words:
    print(word, ":", words.count(word))