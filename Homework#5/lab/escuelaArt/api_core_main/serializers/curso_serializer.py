from rest_framework import serializers
from adminArt.models import Curso

class CursoSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Curso
        fields = "__all__"