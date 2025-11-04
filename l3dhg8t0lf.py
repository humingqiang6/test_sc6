from django.shortcuts import render
from django.http import HttpResponse

def my_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Page',
        'message': 'Hello from the Django view!',
        'data': {'name': 'John', 'age': 30}
    }
    return render(request, 'my_template.html', context)

def about_view(request):
    """
    Another Django view example
    """
    context = {
        'title': 'About Us',
        'about_content': 'This is the about page for our application.'
    }
    return render(request, 'about.html', context)