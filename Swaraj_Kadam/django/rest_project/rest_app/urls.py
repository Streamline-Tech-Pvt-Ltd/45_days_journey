from django.urls import path
from rest_app import views

urlpatterns = [
    path('students/', views.get_students, name='get_students'),
    path('students/add/', views.add_student, name='add_student'),
    path('students/<int:pk>/', views.get_student, name='get_student'),
    path('students/<int:pk>/update/', views.update_student, name='update_student'),
    path('students/<int:pk>/delete/', views.delete_student, name='delete_student'),
]