import 'dart:io';

abstract class Lutador {
  String nome;
  int vida;
  Lutador(this.nome, this.vida);

  void executarHabilidade(int escolha, Lutador alvo);
}

class ManaInsuficiente implements Exception {
  @override
  String toString() => "Cuidado! O mago tentou atacar sem mana suficiente";
}

class Guerreiro extends Lutador {
  Guerreiro(String nome, int vida) : super(nome, vida);
  @override
  void executarHabilidade(int escolha, Lutador alvo) {
    print("--------- Comece a batalha! ---------");

    if (escolha == 1) {
      print("$nome usou soco!");
      alvo.vida -= 10;
    } else if (escolha == 2) {
      print("$nome usou espadada!");
      alvo.vida -= 25;
    } else {
      print("Golpe Inválido!");
    }
  }
}

class Mago extends Lutador {
  int mana;
  Mago(String nome, int vida, this.mana) : super(nome, vida);
  @override
  void executarHabilidade(int escolha, Lutador alvo) {
    if (escolha == 1) {
      print("$nome usou cajadada!");
      alvo.vida -= 5;
    } else if (escolha == 2) {
      if (mana < 20) {
        throw ManaInsuficiente();
      }
      print("$nome lançou uma bola de fogo no inimigo!");
      alvo.vida -= 40;
      mana -= 20;
    } else {
      print("Golpe Inválido!");
    }
  }
}

void main() {

var guerreiro =   Guerreiro("Máximus", 100);
var mago =   Mago("Cedric", 80, 40);

Map<int, Lutador > arena = {

  1: guerreiro,
  2: mago,
};

print("BEM VINDO A ARENA!");

while (guerreiro.vida > 0 && mago.vida > 0 ){
  try {

    print("\nNOVO TURNO");
      print("Escolha quem ataca (1: ${guerreiro.nome}, 2: ${mago.nome})");
      int IdAtacante  = int.parse(stdin.readLineSync()!);

    print("Escolha a Habilidade (1 ou 2):");
    int IdHabilidade  = int.parse(stdin.readLineSync()!);

    Lutador? atacante = arena[IdAtacante];
    Lutador? alvo = arena[IdHabilidade];
  }
}














}
