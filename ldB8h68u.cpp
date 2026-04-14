#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    Animal(std::string n, int i) : nome(n), idade(i) {}

    virtual void fazerSom() const {
        std::cout << "O animal faz um som." << std::endl;
    }

    virtual void informar() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << std::endl;
    }

    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado." << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {}

    void fazerSom() const override {
        std::cout << "O cachorro late: Au Au!" << std::endl;
    }

    void informar() const override {
        Animal::informar();
        std::cout << "Raça: " << raca << std::endl;
    }

    ~Cachorro() {
        std::cout << "Destrutor da classe Cachorro chamado." << std::endl;
    }
};

int main() {
    Animal* animal1 = new Animal("Generico", 5);
    Cachorro* cachorro1 = new Cachorro("Rex", 3, "Pastor Alemão");

    std::cout << "=== Informacoes do Animal ===" << std::endl;
    animal1->informar();
    animal1->fazerSom();

    std::cout << "\n=== Informacoes do Cachorro ===" << std::endl;
    cachorro1->informar();
    cachorro1->fazerSom();

    // Polimorfismo: ponteiro da classe base apontando para objeto derivado
    Animal* animal2 = cachorro1;
    std::cout << "\n=== Polimorfismo ===" << std::endl;
    animal2->fazerSom();

    delete animal1;
    delete cachorro1;

    return 0;
}
