import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:paperless_ngx_app/src/core/data/local/app_temporary_files.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/providers/document_scan_controller.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

const _onePixelPngBase64 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==';

pw.ImageProvider _rawImage(int width, int height) {
  return pw.RawImage(
    bytes: Uint8List(width * height * 4),
    width: width,
    height: height,
  );
}

void _expectZeroMargins(PdfPageFormat format) {
  expect(format.marginLeft, 0);
  expect(format.marginTop, 0);
  expect(format.marginRight, 0);
  expect(format.marginBottom, 0);
}

void main() {
  late Directory baseDirectory;
  late AppTemporaryFiles temporaryFiles;

  setUp(() async {
    baseDirectory = await Directory.systemTemp.createTemp('pdf_composer_test');
    temporaryFiles = AppTemporaryFiles(baseDirectory: baseDirectory);
  });

  tearDown(() async {
    if (await baseDirectory.exists()) {
      await baseDirectory.delete(recursive: true);
    }
  });

  test(
    'pageFormatForImage uses A4 width, image aspect ratio and zero margins',
    () {
      final portrait = PdfDocumentScanComposer.pageFormatForImage(1000, 2000);
      expect(portrait.width, PdfPageFormat.a4.width);
      expect(portrait.height, closeTo(2 * PdfPageFormat.a4.width, 0.01));
      _expectZeroMargins(portrait);

      final landscape = PdfDocumentScanComposer.pageFormatForImage(2000, 1000);
      expect(landscape.width, PdfPageFormat.a4.width);
      expect(landscape.height, closeTo(PdfPageFormat.a4.width / 2, 0.01));
      _expectZeroMargins(landscape);
    },
  );

  test(
    'pageFormatForImage falls back to zero-margin A4 for empty dimensions',
    () {
      final format = PdfDocumentScanComposer.pageFormatForImage(0, 0);
      expect(format.width, PdfPageFormat.a4.width);
      expect(format.height, PdfPageFormat.a4.height);
      _expectZeroMargins(format);
    },
  );

  test('buildDocument creates one zero-margin page per image in order', () {
    const sizes = [(100, 200), (300, 100), (100, 141)];
    final composer = PdfDocumentScanComposer(temporaryFiles: temporaryFiles);

    final document = composer.buildDocument([
      for (final (w, h) in sizes) _rawImage(w, h),
    ]);

    final pages = document.document.pdfPageList.pages;
    expect(pages, hasLength(sizes.length));
    for (var i = 0; i < sizes.length; i++) {
      final (w, h) = sizes[i];
      final format = pages[i].pageFormat;
      expect(format.width / format.height, closeTo(w / h, 0.001));
      expect(format.width, PdfPageFormat.a4.width);
      _expectZeroMargins(format);
    }
  });

  test('composeDocument writes a pdf into the temporary folder', () async {
    final imageFile = File('${baseDirectory.path}/page-1.png');
    await imageFile.writeAsBytes(base64Decode(_onePixelPngBase64));
    final composer = PdfDocumentScanComposer(temporaryFiles: temporaryFiles);

    final path = await composer.composeDocument([imageFile.path]);

    final file = File(path);
    expect(await file.exists(), isTrue);
    expect(await temporaryFiles.contains(path), isTrue);
    final bytes = await file.readAsBytes();
    expect(ascii.decode(bytes.sublist(0, 4)), '%PDF');
  });

  test('composeDocument throws DocumentsFailure for an empty page list', () {
    final composer = PdfDocumentScanComposer(temporaryFiles: temporaryFiles);

    expect(
      composer.composeDocument(const <String>[]),
      throwsA(isA<DocumentsFailure>()),
    );
  });
}
