import requests

BASE_URL = "http://localhost:8000/api-art-v1/"

print("====== 1. EJECUTANDO PRUEBA GET ======")
try:
    response = requests.get(f"{BASE_URL}Escuela_de_Arturo/")
    print(f"Estado de Respuesta: {response.status_code}")
    print("Datos recibidos:")
    print(response.json())
except Exception as e:
    print(f"Error en GET: {e}")

print("\n====== 2. EJECUTANDO PRUEBA POST ======")
nueva_escuela = {
    "name": "Escuela de Artes Arturo",
    "address": "Av. Principal 456",
    "phone": "5551234567",
    "email": "contacto@escuelaarturo.com",
    "fecha_fundacion": "2026-01-01"
}
try:
    response_post = requests.post(f"{BASE_URL}Escuela_de_Arturo/", json=nueva_escuela)
    print(f"Estado de Respuesta: {response_post.status_code}")
    print("Respuesta del Servidor Django:")
    print(response_post.json())
except Exception as e:
    print(f"Error en POST: {e}")