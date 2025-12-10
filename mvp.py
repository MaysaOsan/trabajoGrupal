#!/usr/bin/env python3
import sqlite3
import os

# Archivo de base de datos que SQLite creará
DB_FILE = "gimnasio.db"

# Archivo SQL con la definición de tablas e inserts
SQL_FILE = "gimnasio.sql"

# --- 1. Crear la base de datos y ejecutar gimnasio.sql si no existe ---
if not os.path.exists(DB_FILE):
    print("Creando la base de datos desde gimnasio.sql...")
    conn = sqlite3.connect(DB_FILE)
    conn.execute("PRAGMA foreign_keys = ON;")  # activar restricciones
    cursor = conn.cursor()
    
    # Leer el script SQL
    with open(SQL_FILE, "r", encoding="utf-8") as f:
        sql_script = f.read()
    
    # Ejecutar todo el script
    cursor.executescript(sql_script)
    conn.commit()
    conn.close()
    print("Base de datos creada con éxito!")
else:
    print("La base de datos ya existe, saltando creación...")

# --- 2. Conectar a la base de datos ---
conn = sqlite3.connect(DB_FILE)
conn.execute("PRAGMA foreign_keys = ON;")
cursor = conn.cursor()

# --- 3. Hacer un SELECT simple (MVP) ---
print("\n--- Listado de Clases ---")
cursor.execute("SELECT id, nombre, descripcion, duracion, sala_id FROM clases")
clases = cursor.fetchall()

for c in clases:
    print(f"Clase ID: {c[0]}, Nombre: {c[1]}, Descripción: {c[2]}, Duración: {c[3]} min, Sala ID: {c[4]}")

conn.close()
