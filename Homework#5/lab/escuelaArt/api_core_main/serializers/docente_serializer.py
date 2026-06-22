from rest_framework import serializers
from adminArt.models import Docente

class DocenteSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Docente
        fields = "__all__"