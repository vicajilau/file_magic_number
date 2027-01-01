import 'dart:io';

import 'package:file_magic_number/file_magic_number.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory directory;

  setUp(() => directory = Directory.systemTemp.createTempSync());
  tearDown(() => directory.deleteSync(recursive: true));

  Future<FileMagicNumberType> detect(String name, List<int> bytes) {
    final file = File('${directory.path}/$name')..writeAsBytesSync(bytes);
    return FileMagicNumber.detectFileTypeFromPathOrBlob(file.path);
  }

  const zipHeader = [0x50, 0x4B, 0x03, 0x04];

  for (final type in [
    FileMagicNumberType.docx,
    FileMagicNumberType.xlsx,
    FileMagicNumberType.pptx,
    FileMagicNumberType.epub,
  ]) {
    test('Detects ${type.name} stored as a ZIP container', () async {
      expect(await detect('file.${type.name}', zipHeader), type);
    });
  }

  test('Keeps ZIP for other extensions', () async {
    expect(await detect('file.zip', zipHeader), FileMagicNumberType.zip);
    expect(await detect('file.txt', zipHeader), FileMagicNumberType.zip);
  });

  test('Content wins over a document extension', () async {
    expect(
        await detect('file.docx', '%PDF'.codeUnits), FileMagicNumberType.pdf);
  });
}
