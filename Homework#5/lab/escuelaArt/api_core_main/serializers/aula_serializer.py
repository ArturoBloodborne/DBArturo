from rest_framework import serializers
from adminArt.models import Aula

class AulaSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Aula
        fields = "__all__"