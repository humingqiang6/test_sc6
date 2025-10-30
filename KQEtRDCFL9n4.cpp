#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, int a) : marca(m), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirDetalhes() {
        std::cout << "Veículo - Marca: " << marca << ", Ano: " << ano << std::endl;
    }

    // Método específico da classe base
    void acelerar() {
        std::cout << "O veículo está acelerando..." << std::endl;
    }

    // Destrutor virtual para garantir limpeza adequada
    virtual ~Veiculo() {
        std::cout << "Destrutor de Veiculo chamado." << std::endl;
    }
};

// Classe derivada
class Carro : public Veiculo {
private:
    int numeroPortas;

public:
    // Construtor da classe derivada
    Carro(std::string m, int a, int portas) : Veiculo(m, a), numeroPortas(portas) {}

    // Sobrescrita do método da classe base
    void exibirDetalhes() override {
        std::cout << "Carro - Marca: " << marca << ", Ano: " << ano 
                  << ", Número de portas: " << numeroPortas << std::endl;
    }

    // Método específico da classe derivada
    void abrirPortas() {
        std::cout << "As " << numeroPortas << " portas do carro estão abertas." << std::endl;
    }

    // Destrutor da classe derivada
    ~Carro() {
        std::cout << "Destrutor de Carro chamado." << std::endl;
    }
};

// Exemplo de uso
int main() {
    std::cout << "Demonstração de Herança em C++" << std::endl;
    std::cout << "=================================" << std::endl;

    // Criando um objeto da classe base
    Veiculo v("Generico", 2020);
    v.exibirDetalhes();
    v.acelerar();

    std::cout << std::endl;

    // Criando um objeto da classe derivada
    Carro c("Toyota", 2023, 4);
    c.exibirDetalhes();  // Método sobrescrito
    c.acelerar();        // Método herdado
    c.abrirPortas();     // Método específico da classe derivada

    std::cout << std::endl;

    // Demonstração de polimorfismo
    std::cout << "Polimorfismo:" << std::endl;
    Veiculo* ptr = new Carro("Honda", 2022, 2);
    ptr->exibirDetalhes();  // Chama o método sobrescrito em Carro
    delete ptr;

    return 0;
}