from rest_framework import serializers
from adminArt.models import Estudiante

class EstudianteSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Estudiante
        fields = "__all__"