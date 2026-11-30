import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const video = 'docs/video/presente.mp4';
  const capa = 'docs/video/presente-capa.jpg';

  test('o README mostra a capa e leva ao vídeo de apresentação', () {
    final readme = File('README.md').readAsStringSync();

    expect(readme, contains('## Vídeo de apresentação'));
    expect(readme, contains('src="$capa"'));
    expect(readme, contains('href="$video"'));
  });

  test('o vídeo e a capa estão no repositório e o vídeo tem até 10 MB', () {
    expect(File(capa).existsSync(), isTrue);
    expect(File(video).existsSync(), isTrue);
    expect(File(video).lengthSync(), lessThan(10 * 1000 * 1000));
  });
}
