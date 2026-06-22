#!/usr/bin/env python3
"""Crea respaldos automáticos de fleetsync usando docker exec"""

import subprocess
import os
from datetime import datetime, timedelta

# 🔧 CONFIGURACIÓN (Alineada a tus credenciales de TheStrokes y contenedor fleetsync)
CONTAINER_NAME = "fleetsync_mysql"
DB_NAME = "fleetsync"
DB_USER = "root"
DB_PASSWORD = "TheStrokes"
BACKUP_DIR = "./respaldos"
RETENTION_DAYS = 7  # Mantiene la lógica de tiempo del profesor

os.makedirs(BACKUP_DIR, exist_ok=True)
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

backup_filename = f"Arturo_FleetSync_backup_{timestamp}.sql"
backup_file = os.path.join(BACKUP_DIR, backup_filename)

# Comando estructurado del profesor adaptado a MySQL de Docker
cmd = [
    "docker", "exec", CONTAINER_NAME,
    "mysqldump", f"-u{DB_USER}", f"-p{DB_PASSWORD}",
    "--single-transaction",  # Evita locks en InnoDB (Práctica Profesional)
    "--routines", "--triggers",
    DB_NAME
]

print(f"🔄 Generando respaldo oficial en {backup_file}...")
try:
    with open(backup_file, "w", encoding="utf-8") as f:
        # Ejecución segura mediante paso de listas en subprocess
        subprocess.run(cmd, stdout=f, stderr=subprocess.PIPE, check=True, text=True)
    
    size_kb = os.path.getsize(backup_file) / 1024
    print(f"✅ Respaldo creado con éxito: {backup_file} ({size_kb:.2f} KB)")
except subprocess.CalledProcessError as e:
    print(f"❌ Error en mysqldump: {e.stderr}")
    if os.path.exists(backup_file):
        os.remove(backup_file)
    exit(1)
except FileNotFoundError:
    print("❌ Docker no encontrado. Asegúrate de tener Docker Desktop ejecutándose.")
    exit(1)

# 🧹 Limpieza de respaldos antiguos
cutoff = datetime.now() - timedelta(days=RETENTION_DAYS)
deleted = 0
for filename in os.listdir(BACKUP_DIR):
    # Identificar únicamente los respaldos de este proyecto
    if filename.startswith("Arturo_FleetSync_backup_") and filename.endswith(".sql"):
        path = os.path.join(BACKUP_DIR, filename)
        if datetime.fromtimestamp(os.path.getmtime(path)) < cutoff:
            os.remove(path)
            deleted += 1
            print(f"🗑️ Eliminado por política de retención: {filename}")

print(f"🎉 Proceso finalizado. {deleted} archivos antiguos eliminados de disco." if deleted else "🎉 Proceso finalizado.")