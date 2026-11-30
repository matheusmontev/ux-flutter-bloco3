import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  late String readme;

  setUpAll(() => readme = File('README.md').readAsStringSync());

  test('o README não traz o cronograma nem tarefas com data', () {
    expect(readme, isNot(contains('## Etapas')));
    expect(readme, isNot(contains('- [ ]')));
    expect(readme, isNot(contains('- [x]')));
    expect(readme, isNot(contains(RegExp(r'\d{2}/(11|12)(/\d{4})?'))));
  });

  test('o README não traz responsáveis nem divisão da equipe', () {
    expect(readme, isNot(contains('Responsável')));
    expect(readme, isNot(contains('Responsabilidade')));
    expect(readme, isNot(contains('_a preencher_')));
    expect(readme, isNot(contains('## Telas e divisão da equipe')));
  });
}
