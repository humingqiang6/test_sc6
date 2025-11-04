class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor nomeado
  Pessoa({required this.nome, required this.idade, this.email});

  // Outro construtor nomeado
  Pessoa.anonimo({this.nome = 'Anônimo', this.idade = 0, this.email});

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, email: $email)';
  }
}

void main() {
  // Usando o construtor nomeado padrão
  var pessoa1 = Pessoa(nome: 'João', idade: 30, email: 'joao@email.com');
  print(pessoa1);

  // Usando o construtor nomeado anonimo
  var pessoa2 = Pessoa.anonimo(nome: 'Maria', idade: 25);
  print(pessoa2);

  var pessoa3 = Pessoa.anonimo();
  print(pessoa3);
}