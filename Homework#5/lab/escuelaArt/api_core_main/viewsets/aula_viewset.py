from rest_framework import viewsets
from api_core_main.serializers.aula_serializer import *

# ViewSets define the view behavior.
class AulaViewSet(viewsets.ModelViewSet):
    queryset = Aula.objects.all()
    serializer_class = AulaSerializer
