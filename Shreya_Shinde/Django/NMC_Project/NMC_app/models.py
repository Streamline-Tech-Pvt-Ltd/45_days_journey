from django.db import models

# Create your models here.
class Student(models.Model):
    name = models.CharField(max_length=100)
    age = models.IntegerField()
    email = models.EmailField(unique=True)
    attendance = models.BooleanField(default=False)

    def _str_(self):
        return self.name
    
    class Meta:
        db_table = 'Student'
        
        # NMC_app.Student
        # Student