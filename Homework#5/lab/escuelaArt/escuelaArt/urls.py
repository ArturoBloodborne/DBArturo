from django.contrib import admin
from django.urls import path, include
from rest_framework import permissions
from drf_yasg.views import get_schema_view
from drf_yasg import openapi

# Configuración de Swagger
schema_view = get_schema_view(
   openapi.Info(
      title="API Escuela Arturo",
      default_version='v1',
      description="Sistema de gestión escolar desarrollado con Django REST Framework y PostgreSQL en Docker",
   ),
   public=True,
   permission_classes=(permissions.AllowAny,),
)

urlpatterns = [
    path('admin/', admin.site.urls),
    
    # Aquí incluyes tu app api_core_main (la que tiene tus rutas de la otra captura)
    path('', include('api_core_main.urls')),
    
    # Nuevas rutas para la documentación interactiva
    path('swagger/', schema_view.with_ui('swagger', cache_timeout=0), name='schema-swagger-ui'),
    path('redoc/', schema_view.with_ui('redoc', cache_timeout=0), name='schema-redoc'),
]