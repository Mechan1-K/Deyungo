from django.urls import path
from . import views

urlpatterns = [
    path('', views.home, name='home'),
    path('download/', views.download, name='download'),
    path('wiki/', views.wiki, name='wiki'),
    path('authors/', views.authors, name='authors'),
]
