from django.contrib import admin
from .models import Escuela, Docente, Curso, Aula, Estudiante, Horario, Inscripcion
# Register your models here.
admin.site.register(Escuela)
admin.site.register(Docente)
admin.site.register(Curso)
admin.site.register(Aula)
admin.site.register(Estudiante)
admin.site.register(Horario)
admin.site.register(Inscripcion)