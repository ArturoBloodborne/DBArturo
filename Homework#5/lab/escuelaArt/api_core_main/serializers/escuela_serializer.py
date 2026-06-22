from rest_framework import serializers
from adminArt.models import Escuela

class EscuelaSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Escuela
        fields = "__all__"