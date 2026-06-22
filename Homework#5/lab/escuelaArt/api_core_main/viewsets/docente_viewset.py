from rest_framework import viewsets
from api_core_main.serializers.docente_serializer import *

# ViewSets define the view behavior.
class DocenteViewSet(viewsets.ModelViewSet):
    queryset = Docente.objects.all()
    serializer_class = DocenteSerializer
