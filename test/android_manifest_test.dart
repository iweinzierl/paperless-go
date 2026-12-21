import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('application element disables Android backups', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();

    final applicationTag = RegExp(
      r'<application\b[^>]*>',
      dotAll: true,
    ).firstMatch(manifest);

    expect(applicationTag, isNotNull);
    expect(applicationTag!.group(0), contains('android:allowBackup="false"'));
  });
}
