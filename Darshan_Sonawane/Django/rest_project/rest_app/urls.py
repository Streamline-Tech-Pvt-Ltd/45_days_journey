from django.urls import path
from . import views


urlpatterns = [

    path('students/', views.get_students, name='get_students'),

    path('add/', views.add_student, name='add_student'),

    path('student/<int:pk>/', views.get_student, name='get_student'),

    path('update/<int:pk>/', views.update_student, name='update_student'),

    path('delete/<int:pk>/', views.delete_student, name='delete_student'),

]