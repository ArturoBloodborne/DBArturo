from rest_framework import serializers
from adminArt.models import Horario

class HorarioSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Horario
        fields = "__all__"