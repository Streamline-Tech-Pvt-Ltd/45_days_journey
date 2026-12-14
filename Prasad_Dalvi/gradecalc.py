marks = []
for i in range(1, 6):
    score = float(input(f"Enter marks for subject {i} (out of 100): "))
    marks.append(score)

total = sum(marks)
percentage = total / 5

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

print(f"\nTotal Marks: {total:.2f} / 500")
print(f"Percentage: {percentage:.2f}%")
print(f"Grade: {grade}")