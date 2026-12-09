print("Enter marks of 5 subjects out of 100 : ")
m1=float(input("Enter marks of subject 1: "))
m2=float(input("Enter marks of subject 2: "))
m3=float(input("Enter marks of subject 3: "))
m4=float(input("Enter marks of subject 4: "))
m5=float(input("Enter marks of subject 5: "))

total=m1+m2+m3+m4+m5
percentage=(total/500)*100

if percentage>=90:
    grade = "A+"
elif percentage>=75:
    grade = "A"
elif percentage>=60:
    grade = "B"
elif percentage>=40:
    grade = "C"
else:
    grade = "Fail"

print("Total marks:", total, "/500")
print("Percentage:", percentage)
print("Grade:", grade)