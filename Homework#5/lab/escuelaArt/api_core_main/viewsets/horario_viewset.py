from rest_framework import viewsets
from api_core_main.serializers.horario_serializer import *

# ViewSets define the view behavior.
class HorarioViewSet(viewsets.ModelViewSet):
    queryset = Horario.objects.all()
    serializer_class = HorarioSerializer
