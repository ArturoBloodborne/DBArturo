from django.db import models

# 1. Tabla Escuela (Ya la tenías)
class Escuela(models.Model):
    name = models.CharField(max_length=100)
    address = models.CharField(max_length=200)
    phone = models.CharField(max_length=20)
    email = models.EmailField()
    fecha_fundacion = models.DateTimeField()
    numero_registro = models.IntegerField(blank=True, null=True)

    def __str__(self):
        return self.name

# 2. Tabla Docente (Ya la tenías)
class Docente(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField()
    telefono = models.CharField(max_length=20)
    fecha_contratacion = models.DateTimeField()
    escuela = models.ForeignKey(Escuela, on_delete=models.CASCADE)

    def __str__(self):
        return self.name


# --- NUEVAS TABLAS RELACIONADAS ---

# 3. Tabla Aula (Salones de clase físicos que pertenecen a una Escuela)
class Aula(models.Model):
    codigo = models.CharField(max_length=10) # Ej: "A-101", "Taller-Arte"
    capacidad = models.IntegerField()
    escuela = models.ForeignKey(Escuela, on_delete=models.CASCADE)

    def __str__(self):
        return f"{self.codigo} ({self.escuela.name})"


# 4. Tabla Curso (Las materias. Se dictan en una Aula y por un Docente)
class Curso(models.Model):
    nombre_curso = models.CharField(max_length=150) # Ej: "Pintura al Óleo"
    descripcion = models.TextField(blank=True, null=True)
    creditos = models.IntegerField(default=1)
    docente = models.ForeignKey(Docente, on_delete=models.CASCADE)
    aula = models.ForeignKey(Aula, on_delete=models.SET_NULL, null=True)

    def __str__(self):
        return self.nombre_curso


# 5. Tabla Estudiante (Los alumnos que se inscriben a una Escuela)
class Estudiante(models.Model):
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    telefono = models.CharField(max_length=20, blank=True, null=True)
    fecha_inscripcion = models.DateTimeField(auto_now_add=True)
    escuela = models.ForeignKey(Escuela, on_delete=models.CASCADE)

    def __str__(self):
        return self.name


# 6. Tabla Inscripcion (Une al Estudiante con el Curso que va a tomar)
class Inscripcion(models.Model):
    estudiante = models.ForeignKey(Estudiante, on_delete=models.CASCADE)
    curso = models.ForeignKey(Curso, on_delete=models.CASCADE)
    fecha_registro = models.DateTimeField(auto_now_add=True)
    calificacion_final = models.DecimalField(max_digits=4, decimal_places=2, blank=True, null=True)

    class Meta:
        unique_together = ('estudiante', 'curso') # Evita duplicar un alumno en el mismo curso
        verbose_name = "Inscripción"
        verbose_name_plural = "Inscripciones"

    def __str__(self):
        return f"{self.estudiante.name} -> {self.curso.nombre_curso}"


# 7. Tabla Horario (Define los días y horas de los Cursos)
class Horario(models.Model):
    DIAS = [
        ('LUN', 'Lunes'),
        ('MAR', 'Martes'),
        ('MIE', 'Miércoles'),
        ('JUE', 'Jueves'),
        ('VIE', 'Viernes'),
    ]
    curso = models.ForeignKey(Curso, on_delete=models.CASCADE)
    dia = models.CharField(max_length=3, choices=DIAS)
    hora_inicio = models.TimeField()
    hora_fin = models.TimeField()

    def __str__(self):
        return f"{self.curso.nombre_curso} - {self.dia} ({self.hora_inicio})"