function solve_linear_equation(a, b)
    # Resuelve la ecuación lineal ax + b = 0
    # Devuelve el valor de x
    if a == 0
        if b == 0
            return "Infinitas soluciones (cualquier x satisface la ecuación)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplo: resolver 2x + 4 = 0")
result = solve_linear_equation(2, 4)
println("x = ", result)

# Guardar la función en un archivo con nombre aleatorio
using Random
filename = "ecuacion_lineal_" * string(randstring(8)) * ".jl"
open(filename, "w") do f
    write(f, """
function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones"
        else
            return "No tiene solución"
        end
    else
        x = -b / a
        return x
    end
end
""")
end

println("Función guardada en: ", filename)