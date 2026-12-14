# Problem 1: Student Grade Calculator

# Question: Take marks of 5 subjects as input from the user. Calculate the total, percentage, and assign a grade:

# 90 and above: A+
# 75 to 89: A
# 60 to 74: B
# 40 to 59: C
# Below 40: Fail





subjects = []
for i in range(5):
    subject = float(input(f"Enter marks for subject {i+1}: "))
    subjects.append(subject)

total = sum(subjects)
percentage = (total / 500) * 100

if percentage >= 90:
    grade = "A+"
elif percentage >= 75:
    grade = "A"
elif percentage >= 60:
    grade = "B"
elif percentage >= 40:
    grade = "C"
else:
    grade = "Fail"

print(f"Total: {total}")
print(f"Percentage: {percentage:.2f}%")
print(f"Grade: {grade}")