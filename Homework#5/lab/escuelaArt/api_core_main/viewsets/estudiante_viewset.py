from rest_framework import viewsets
from api_core_main.serializers.estudiante_serializer import *

# ViewSets define the view behavior.
class EstudianteViewSet(viewsets.ModelViewSet):
    queryset = Estudiante.objects.all()
    serializer_class = EstudianteSerializer
    filterset_fields = ['escuela', 'email']