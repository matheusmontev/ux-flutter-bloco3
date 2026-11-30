import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const integrantes = [
    'Alex Gabriel',
    'Clara Gabryellen',
    'Guilherme Brandão de Araújo',
    'Gustavo Azevedo',
    'Gustavo Muniz',
    'Icaro Menezes',
    'Igor dos Santos Vieira',
    'Igor Santos de Britto',
    'Jhon Luiz',
    'João Vitor Souza Bomfim',
    'Matheus Silva',
    'Natan Correia',
    'Rayan Santos',
  ];

  test('o README lista os integrantes do grupo', () {
    final readme = File('README.md').readAsStringSync();

    expect(readme, contains('## Equipe'));
    for (final nome in integrantes) {
      expect(readme, contains('- $nome'));
    }
  });
}
