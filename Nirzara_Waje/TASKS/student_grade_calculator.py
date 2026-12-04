# Problem 1: Student Grade Calculator

# Question: Take marks of 5 subjects as input from the user. Calculate the total, percentage, and assign a grade:

# 90 and above: A+
# 75 to 89: A
# 60 to 74: B
# 40 to 59: C
# Below 40: Fail

print("Enter the marks of 5 subjects out of 100: ")
Maths= int(input("Enter the Marks of Maths: "))
AIML= int(input("Enter the Marks of AIML: "))
DS= int(input("Enter the Marks of DS: "))
CN= int(input("Enter the Marks of CN: "))
DBMS= int(input("Enter the Marks of DBMS: "))

total= Maths + AIML + DS + CN + DBMS
percentage= (total/500)*100

print("Total Marks:", total)
print("Percentage:", percentage)

if percentage >= 90:
    print("Grade: A+")
elif percentage >= 75:
    print("Grade: A")
elif percentage >= 60:
    print("Grade: B")
elif percentage >= 40:
    print("Grade: C")
else:
    print("Grade: Fail")