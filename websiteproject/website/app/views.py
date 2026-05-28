from django.shortcuts import render
from .models import Item

def home(request):
    return render(request, 'app/home.html')

def download(request):
    return render(request, 'app/download.html')

def wiki(request):
    items = Item.objects.all().order_by('name')
    return render(request, 'app/wiki.html', {'items': items})

def authors(request):
    return render(request, 'app/authors.html')
