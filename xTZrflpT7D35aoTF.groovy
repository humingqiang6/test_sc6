#!/usr/bin/env groovy

// Variables para demostrar interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"
def saldo = 1234.56

println "Ejemplos de interpolación de cadenas en Groovy:"
println ""

// Interpolación simple de variables
println "1. Interpolación simple:"
println "Nombre: ${nombre}"
println "Apellido: ${apellido}"
println ""

// Interpolación en una cadena más compleja
println "2. Interpolación en contexto:"
println "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
println ""

// Interpolación con expresiones
println "3. Interpolación con expresiones:"
println "Nombre completo: ${nombre + ' ' + apellido}"
println "Edad en meses: ${edad * 12}"
println "Saldo formateado: ${String.format('%.2f', saldo)}"
println ""

// Interpolación con métodos
println "4. Interpolación con métodos:"
println "Nombre en mayúsculas: ${nombre.toUpperCase()}"
println "Longitud del apellido: ${apellido.size()}"
println ""

// Interpolación en cadenas multilínea
println "5. Interpolación en cadenas multilínea:"
def mensaje = """
    Información del usuario:
    - Nombre: ${nombre}
    - Apellido: ${apellido}
    - Edad: ${edad} años
    - Vive en: ${ciudad}
    - Saldo: ${saldo} euros
"""
println mensaje

// Interpolación con condiciones
println "6. Interpolación con operaciones condicionales:"
def estado = edad >= 18 ? "mayor de edad" : "menor de edad"
println "El usuario es ${estado}"