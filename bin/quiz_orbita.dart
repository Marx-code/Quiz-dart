import 'dart:io';

import 'package:quiz_orbita/perguntas.dart';

void main() {
  print('=== QUIZ DART BÁSICO ===');
  print('Boas-vindas! Teste seus conhecimentos sobre a linguagem Dart.');

  final nome = lerNome();
  if (nome == null) return;

  print('\n Olá, $nome! Digite A, B, C ou D.');
  do {
    var acertos = 0;
    var numero = 0;
    for (final pergunta in perguntas) {
      numero++;
      print('\n$numero/${perguntas.length} - ${pergunta.enunciado}');
      for (final alternativa in pergunta.alternativas.entries) {
        print('${alternativa.key}) ${alternativa.value}');
      }

      final resposta = lerOpcao('Sua resposta: ', pergunta.alternativas.keys);
      if (resposta == null) {
        print('\nA rodada foi encerrada antes do fim, $nome.');
        return;
      }

      final correta = pergunta.correta;
      if (resposta == correta) {
        acertos++;
        print('Acertou, $nome!');
      } else {
        final alternativa = pergunta.alternativas[correta];
        print(
          'Resposta incorreta. A alternativa correta é $correta) $alternativa.',
        );
      }
    }
    mostrarResultado(nome, acertos, perguntas.length);
  } while (lerOpcao('\nJogar novamente? (S/N): ', ['S', 'N']) == 'S');

  print('Até a próxima, $nome!');
}

String? lerNome() {
  while (true) {
    stdout.write('Qual é o seu nome? ');
    final nome = stdin.readLineSync()?.trim();
    if (nome == null) return null;
    if (nome.isNotEmpty) return nome;
    print('Digite seu nome para começar.');
  }
}

String? lerOpcao(String mensagem, Iterable<String> opcoes) {
  while (true) {
    stdout.write(mensagem);
    final resposta = stdin.readLineSync()?.trim().toUpperCase();
    if (resposta == null) return null;
    if (opcoes.contains(resposta)) return resposta;
    print('Opção inválida. Digite ${opcoes.join(', ')}.');
  }
}

void mostrarResultado(String nome, int acertos, int total) {
  final unidade = acertos == 1 ? 'pergunta correta' : 'perguntas corretas';
  print('\nPontuação de $nome: $acertos de $total $unidade.');
  if (acertos == total) {
    print('$nome! Você acertou todas.');
  } else if (acertos * 2 >= total) {
    print('Bom trabalho, $nome! Você já conhece vários conceitos de Dart.');
  } else {
    print('Aprenda mais, $nome. Tente outra rodada!');
  }
}
