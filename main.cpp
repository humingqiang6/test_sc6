#include <iostream>
#include "rectangulo.h"

int main() {
    // Crear un rectángulo de ejemplo
    Rectangulo rect(5.0, 3.0);

    // Calcular y mostrar el área y el perímetro
    std::cout << "Área: " << rect.area() << std::endl;
    std::cout << "Perímetro: " << rect.perimetro() << std::endl;

    return 0;
}