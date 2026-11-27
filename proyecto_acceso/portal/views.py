from django.contrib.auth.decorators import login_required
from django.shortcuts import render


# Pública: cualquier visitante puede verla
def inicio(request):
    return render(request, 'portal/inicio.html')


# Protegidas: sin sesión activa, Django redirige solo al login
@login_required
def panel(request):
    return render(request, 'portal/panel.html')


@login_required
def reportes(request):
    return render(request, 'portal/reportes.html')


@login_required
def perfil(request):
    return render(request, 'portal/perfil.html')
