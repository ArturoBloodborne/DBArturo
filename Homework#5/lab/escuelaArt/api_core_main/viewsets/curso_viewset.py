from rest_framework import viewsets
from api_core_main.serializers.curso_serializer import *

class CursoViewSet(viewsets.ModelViewSet):
    queryset = Curso.objects.all()
    serializer_class = CursoSerializer
    filterset_fields = ['docente', 'aula']