#!/usr/bin/env python3
"""Genera N registros aleatorios en fleetsync usando Faker + Geopy (Versión Expandida a 5 Tablas)"""

import mysql.connector
from faker import Faker
from geopy.geocoders import Nominatim
import random
import time
from datetime import timedelta

# 🔧 CONFIGURACIÓN (Alineada a tus credenciales de TheStrokes)
NUM_REGISTROS = 50  # ⬅️ Cantidad de iteraciones principales
DB_CONFIG = {
    "host": "localhost",
    "user": "root",
    "password": "TheStrokes",
    "database": "fleetsync"
}

fake = Faker('es_MX')
geolocator = Nominatim(user_agent="gestion_viajes_edu/1.0")

CIUDADES = [
    "Madrid, España", "Barcelona, España", "Valencia, España", "Sevilla, España",
    "Ciudad de México, México", "Guadalajara, México", "Buenos Aires, Argentina",
    "Lima, Perú", "Bogotá, Colombia", "Santiago, Chile"
]

# 🌍 Cache de coordenadas
coord_cache = {}
for ciudad in CIUDADES:
    try:
        loc = geolocator.geocode(ciudad)
        if loc:
            coord_cache[ciudad] = (loc.latitude, loc.longitude)
        time.sleep(1.2)  # Respetar límites de Nominatim
    except Exception as e:
        print(f"⚠️ No se pudo geocodificar {ciudad}: {e}")

print(f"🌍 Coordenadas obtenidas para {len(coord_cache)} ciudades únicas.")

# Conectando a tu Docker MySQL
conn = mysql.connector.connect(**DB_CONFIG)
cursor = conn.cursor()

try:
    # 🚚 PASO PREVIO EXCLUSIVO: Generar un pull de vehículos antes de los viajes
    print("🚚 Pre-generando flota de vehículos...")
    vehiculos_creados_ids = []
    modelos_flota = ['Ford Transit', 'Mercedes Sprinter', 'Chevrolet Isuzu', 'Nissan NV2500']
    
    # Creamos primero 20 vehículos flotantes para tener de dónde elegir libremente
    for _ in range(20):
        patente = fake.unique.license_plate()
        modelo = random.choice(modelos_flota)
        capacidad = round(random.uniform(800.0, 3500.0), 2)
        cursor.execute(
            "INSERT INTO vehiculos (patente_placa, modelo, capacidad_kg, usuario_id) VALUES (%s, %s, %s, NULL)",
            (patente, modelo, capacidad)
        )
        vehiculos_creados_ids.append(cursor.lastrowid)
    conn.commit()

    print("🚀 Iniciando bucle principal de inyección (5 Tablas enlazadas)...")
    for _ in range(NUM_REGISTROS):
        
        # 1️⃣ Tabla: Usuario / Conductor 
        cursor.execute(
            "INSERT INTO usuario (nombre, email, telefono) VALUES (%s, %s, %s)",
            (fake.name(), fake.unique.email(), fake.phone_number())
        )
        usuario_id = cursor.lastrowid

        # Asignar aleatoriamente un conductor a alguno de los vehículos creados para mantener lógica de negocio
        if vehiculos_creados_ids and random.random() > 0.3:
            vehiculo_id_asignado = random.choice(vehiculos_creados_ids)
            cursor.execute(
                "UPDATE vehiculos SET usuario_id = %s WHERE id = %s AND usuario_id IS NULL",
                (usuario_id, vehiculo_id_asignado)
            )

        # 2️⃣ Tabla: Rutas ( con Geopy)
        c_origen = random.choice(list(coord_cache.keys()))
        c_destino = random.choice([c for c in coord_cache.keys() if c != c_origen])
        lat1, lon1 = coord_cache[c_origen]
        lat2, lon2 = coord_cache[c_destino]
        nombre_ruta = f"Ruta {c_origen.split(',')[0]} → {c_destino.split(',')[0]}"

        cursor.execute(
            "INSERT INTO rutas (nombre, origen_lat, origen_lon, destino_lat, destino_lon) VALUES (%s, %s, %s, %s, %s)",
            (nombre_ruta, lat1, lon1, lat2, lon2)
        )
        ruta_id = cursor.lastrowid

        # 3️⃣ Tabla: Viaje (Expandida para incluir la llave foránea obligatoria de vehiculo_id)
        fecha_salida = fake.date_time_between(start_date='-6mo', end_date='now')
        estado = random.choice(['pendiente', 'en_curso', 'completado', 'fallido'])
        
        if estado == 'completado':
            fecha_llegada = fecha_salida + timedelta(hours=random.randint(2, 12))
        else:
            fecha_llegada = None
            
        vehiculo_id = random.choice(vehiculos_creados_ids)

        cursor.execute(
            "INSERT INTO viaje (usuario_id, ruta_id, vehiculo_id, fecha_salida, fecha_llegada, estado) VALUES (%s, %s, %s, %s, %s, %s)",
            (usuario_id, ruta_id, vehiculo_id, fecha_salida, fecha_llegada, estado)
        )
        viaje_id = cursor.lastrowid

        # 4️⃣ Tabla: Historial Estados 
        # Todo viaje inicia en estado pendiente históricamente
        cursor.execute(
            "INSERT INTO historial_estados (viaje_id, estado_anterior, estado_nuevo) VALUES (%s, NULL, 'pendiente')",
            (viaje_id,)
        )
        
        # Si el estado final cambió, se añade el log del cambio de estado del delivery
        if estado != 'pendiente':
            cursor.execute(
                "INSERT INTO historial_estados (viaje_id, estado_anterior, estado_nuevo) VALUES (%s, 'pendiente', %s)",
                (viaje_id, estado)
            )

        # Hacer commit por cada iteración exitosa
        conn.commit()

    print(f"✅ Se cargaron los datos exitosamente bajo la arquitectura FleetSync (5 Tablas Relacionadas).")

except Exception as e:
    print(f"❌ Error al insertar datos en la base: {e}")
    conn.rollback()
finally:
    cursor.close()
    conn.close()