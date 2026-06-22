from rest_framework import viewsets
from api_core_main.serializers.escuela_serializer import *

# ViewSets define the view behavior.
class EscuelaViewSet(viewsets.ModelViewSet):
    queryset = Escuela.objects.all()
    serializer_class = EscuelaSerializer
