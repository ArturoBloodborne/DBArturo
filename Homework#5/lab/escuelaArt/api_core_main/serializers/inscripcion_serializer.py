from rest_framework import serializers
from adminArt.models import Inscripcion

class InscripcionSerializer(serializers.HyperlinkedModelSerializer):
    class Meta:
        model = Inscripcion
        fields = "__all__"