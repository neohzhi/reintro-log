import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/services/export_service.dart';

void main() {
  test('deleteTempExports removes only leftover export files', () async {
    final dir = Directory.systemTemp.createTempSync('reintro_export_test');
    addTearDown(() => dir.deleteSync(recursive: true));

    final json = File('${dir.path}/${ExportService.exportFilePrefix}1.json')
      ..writeAsStringSync('{}');
    final csv = File('${dir.path}/${ExportService.exportFilePrefix}2.csv')
      ..writeAsStringSync('a,b');
    final other = File('${dir.path}/unrelated.txt')..writeAsStringSync('keep');

    await ExportService.deleteTempExports(dir: dir);

    expect(json.existsSync(), isFalse);
    expect(csv.existsSync(), isFalse);
    expect(other.existsSync(), isTrue);
  });

  test('deleteTempExports tolerates a missing directory', () async {
    final missing = Directory('${Directory.systemTemp.path}/no_such_dir_xyz');
    await ExportService.deleteTempExports(dir: missing);
  });
}
