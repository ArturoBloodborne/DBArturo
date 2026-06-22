from rest_framework import viewsets
from api_core_main.serializers.inscripcion_serializer import *

# ViewSets define the view behavior.
class InscripcionViewSet(viewsets.ModelViewSet):
    queryset = Inscripcion.objects.all()
    serializer_class = InscripcionSerializer
