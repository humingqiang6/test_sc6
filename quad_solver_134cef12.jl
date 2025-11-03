function solve_quadratic(a::Float64, b::Float64, c::Float64)
    """
    Решает квадратное уравнение ax^2 + bx + c = 0
    Возвращает кортеж из двух корней (x1, x2) или Nothing, если корней нет
    """
    discriminant = b^2 - 4*a*c
    
    if discriminant < 0
        return nothing  # Нет действительных корней
    elseif discriminant == 0
        x = -b / (2*a)
        return (x, x)  # Один корень (с кратностью 2)
    else
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("x^2 - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("x^2 + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))