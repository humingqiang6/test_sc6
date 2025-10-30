#!/usr/bin/env python3

import random

# Crear un diccionario con información de contacto
contact_info = {
    "nombre": "Juan Pérez",
    "email": "juan.perez@example.com",
    "telefono": "+1234567890",
    "direccion": "Calle Falsa 123, Ciudad, País"
}

# Generar un nombre de archivo aleatorio
random_filename = f"contact_{random.randint(1000, 9999)}.txt"

# Guardar el diccionario en el archivo
with open(random_filename, 'w') as file:
    file.write("Información de Contacto:\n")
    for key, value in contact_info.items():
        file.write(f"{key.capitalize()}: {value}\n")

print(f"Información de contacto guardada en: {random_filename}")