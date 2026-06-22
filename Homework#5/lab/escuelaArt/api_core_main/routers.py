from rest_framework import routers
from .viewsets.aula_viewset import AulaViewSet
from .viewsets.curso_viewset import CursoViewSet
from .viewsets.docente_viewset import DocenteViewSet
from .viewsets.escuela_viewset import EscuelaViewSet
from .viewsets.estudiante_viewset import EstudianteViewSet
from .viewsets.horario_viewset import HorarioViewSet
from .viewsets.inscripcion_viewset import InscripcionViewSet




router = routers.DefaultRouter()
router.register(r'aulas', AulaViewSet, basename='aula')
router.register(r'cursos', CursoViewSet, basename='curso')
router.register(r'docentes', DocenteViewSet, basename='docente')
router.register(r"Escuela_de_Arturo", EscuelaViewSet, basename='escuela')
router.register(r'estudiantes', EstudianteViewSet, basename='estudiante')
router.register(r'horarios', HorarioViewSet, basename='horario')
router.register(r'inscripciones', InscripcionViewSet, basename='inscripcion')