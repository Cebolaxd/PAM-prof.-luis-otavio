import 'dart:io';
import 'dart:math';

void main() {
  final palavras = ['banana', 'abacate', 'morango', 'laranja', 'uva', 'melancia', 'pera', 'cereja'];
  final maxTentativas = 6;
  final random = Random();

  print('=== JOGO DA FORCA ===');

  bool jogarNovamente = true;

  while (jogarNovamente) {
    final palavraSecreta = palavras[random.nextInt(palavras.length)];
    final letrasAdivinhadas = <String>{};
    var tentativasErradas = 0;

    while (tentativasErradas < maxTentativas) {
      print('\nPalavra: ${mostrarPalavra(palavraSecreta, letrasAdivinhadas)}');
      print('Tentativas restantes: ${maxTentativas - tentativasErradas}');
      stdout.write('Digite uma letra: ');
      final entrada = stdin.readLineSync()?.toLowerCase();

      if (entrada == null || entrada.length != 1 || !RegExp(r'^[a-z]$').hasMatch(entrada)) {
        print('Digite apenas UMA letra válida.');
        continue;
      }

      if (letrasAdivinhadas.contains(entrada)) {
        print('Você já tentou essa letra.');
        continue;
      }

      letrasAdivinhadas.add(entrada);

      if (palavraSecreta.contains(entrada)) {
        print('Boa! A letra "$entrada" está na palavra.');
      } else {
        tentativasErradas++;
        print('A letra "$entrada" não está na palavra.');
      }

      if (verificaVitoria(palavraSecreta, letrasAdivinhadas)) {
        print('\n🎉 Parabéns! Você adivinhou a palavra: $palavraSecreta');
        break;
      }
    }

    if (!verificaVitoria(palavraSecreta, letrasAdivinhadas)) {
      print('\n💀 Você perdeu! A palavra era: $palavraSecreta');
    }

    stdout.write('\nDeseja jogar novamente? (s/n): ');
    final resposta = stdin.readLineSync()?.toLowerCase();
    if (resposta != 's') {
      jogarNovamente = false;
      print('\nObrigado por jogar! 👋');
    }
  }
}

String mostrarPalavra(String palavra, Set<String> letrasAdivinhadas) {
  return palavra
      .split('')
      .map((letra) => letrasAdivinhadas.contains(letra) ? letra : '_')
      .join(' ');
}

bool verificaVitoria(String palavra, Set<String> letrasAdivinhadas) {
  for (var letra in palavra.split('')) {
    if (!letrasAdivinhadas.contains(letra)) {
      return false;
    }
  }
  return true;
}
