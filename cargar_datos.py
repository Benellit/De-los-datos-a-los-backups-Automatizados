#!/usr/bin/env python3
"""Genera N registros aleatorios en DBGESTIONVIAJES mapeando las 5 tablas de FleetSync"""

import mysql.connector
from faker import Faker
from geopy.geocoders import Nominatim
import random
import time
from datetime import timedelta

NUM_REGISTROS = 50  
DB_CONFIG = {
    "host": "localhost",
    "user": "admin",
    "password": "adminpass",
    "database": "DBGESTIONVIAJES"
}

fake = Faker('es_ES')
geolocator = Nominatim(user_agent="fleet_sync_edu/1.0")

CIUDADES = [
    "Madrid, España", "Barcelona, España", "Valencia, España", "Sevilla, España",
    "Ciudad de México, México", "Guadalajara, México", "Buenos Aires, Argentina",
    "Lima, Perú", "Bogotá, Colombia", "Santiago, Chile"
]

coord_cache = {}
print("🌍 Obteniendo coordenadas de ciudades...")
for ciudad in CIUDADES:
    try:
        loc = geolocator.geocode(ciudad)
        if loc:
            coord_cache[ciudad] = (loc.latitude, loc.longitude)
        time.sleep(1.2) 
    except Exception as e:
        print(f"⚠️ No se pudo geocodificar {ciudad}: {e}")

conn = mysql.connector.connect(**DB_CONFIG)
cursor = conn.cursor()

try:
    # 1️⃣ Poblar Vehículos preliminares
    vehiculo_ids = []
    print("🚚 Insertando vehículos...")
    for _ in range(15):
        patente = fake.bothify(text='??##??').upper()
        modelo = f"{random.choice(['Volvo', 'Scania', 'Mercedes', 'Isuzu'])} {random.choice(['FMX', 'R450', 'Actros', 'NPR'])}"
        capacidad = round(random.uniform(1500.0, 12000.0), 2)
        cursor.execute(
            "INSERT INTO vehiculo (patente, modelo, capacidad_kg) VALUES (%s, %s, %s)",
            (patente, modelo, capacidad)
        )
        vehiculo_ids.append(cursor.lastrowid)

    # 2️⃣ Poblar Conductores preliminares
    conductor_ids = []
    print("👨‍✈️ Insertando conductores...")
    for _ in range(15):
        licencia = fake.bothify(text='LIC-#########')
        cursor.execute(
            "INSERT INTO conductor (nombre, licencia, telefono) VALUES (%s, %s, %s)",
            (fake.name(), licencia, fake.phone_number())
        )
        conductor_ids.append(cursor.lastrowid)

    # 3️⃣ Poblar Usuarios, Rutas y transacciones de Viajes
    print(f"📦 Generando {NUM_REGISTROS} órdenes de viaje...")
    for _ in range(NUM_REGISTROS):
        # Insertar Usuario
        cursor.execute(
            "INSERT INTO usuario (nombre, email, telefono) VALUES (%s, %s, %s)",
            (fake.name(), fake.email(), fake.phone_number())
        )
        usuario_id = cursor.lastrowid

        # Insertar Ruta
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

        # Asignar Viaje vinculando las 5 entidades
        fecha_salida = fake.date_time_between(start_date='-2mo', end_date='now')
        fecha_llegada = fecha_salida + timedelta(days=random.randint(1, 4))
        estado = random.choice(['pendiente', 'en_curso', 'completado'])
        v_id = random.choice(vehiculo_ids)
        c_id = random.choice(conductor_ids)

        cursor.execute(
            "INSERT INTO viaje (usuario_id, ruta_id, vehiculo_id, conductor_id, fecha_salida, fecha_llegada, estado) VALUES (%s, %s, %s, %s, %s, %s, %s)",
            (usuario_id, ruta_id, v_id, c_id, fecha_salida, fecha_llegada, estado)
        )

    conn.commit()
    print(f"✅ Éxito: ¡Las 5 tablas de FleetSync han sido pobladas!")

except Exception as e:
    print(f"❌ Error al insertar: {e}")
    conn.rollback()
finally:
    cursor.close()
    conn.close()