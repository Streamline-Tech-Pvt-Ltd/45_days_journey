#Question: Take marks of 5 subjects as input from the user. Calculate the total, percentage, and assign a grade:

#90 and above: A+
#75 to 89: A
#60 to 74: B
#40 to 59: C
#Below 40: Fail

student = []
for i in range(5):
    marks = int(input(f"Enter marks for subject {i+1}:"))
    student.append(marks)

total = sum(student)
percentage = (total / 500) * 100

if percentage >= 90:
    grade = "A+"
elif percentage >= 75:
    grade = "A"
elif percentage >= 60:
    grade = "B"
elif percentage >=40:
    grade = "C"
else:
    grade = "Fail"

print(f"Total Marks: {total}")
print(f"Percentage: {percentage}%")
print(f"Grade: {grade}")

