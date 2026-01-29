/// Classe exemplo com construtor nomeado em Dart.
class Pessoa {
  final String nome;
  final int idade;
  final String cidade;

  /// Construtor nomeado para criar uma pessoa com nome e idade.
  Pessoa.comNomeEIdade(this.nome, this.idade) : cidade = 'Desconhecida';

  /// Construtor nomeado para criar uma pessoa completa.
  Pessoa.completo(this.nome, this.idade, this.cidade);

  /// Construtor nomeado com valor padrão.
  Pessoa.comNome(String nome) : idade = 0, cidade = 'Desconhecida';

  @override
  String toString() {
    return 'Pessoa{nome: $nome, idade: $idade, cidade: $cidade}';
  }
}

void main() {
  final p1 = Pessoa.comNomeEIdade('Ana', 25);
  final p2 = Pessoa.completo('Carlos', 30, 'São Paulo');
  final p3 = Pessoa.comNome('Beatriz');

  print(p1);
  print(p2);
  print(p3);
}
