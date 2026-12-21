import 'dart:io';

import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:paperless_ngx_app/src/core/data/local/app_temporary_files.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/providers/documents_providers.dart';

final documentScannerProvider = Provider<DocumentScanner>(
  (ref) => const SystemDocumentScanner(),
);

final documentScanComposerProvider = Provider<DocumentScanComposer>(
  (ref) => PdfDocumentScanComposer(
    temporaryFiles: ref.watch(appTemporaryFilesProvider),
  ),
);

final documentImportPickerProvider = Provider<DocumentImportPicker>(
  (ref) => SystemDocumentImportPicker(
    temporaryFiles: ref.watch(appTemporaryFilesProvider),
  ),
);

final documentScanControllerProvider =
    AutoDisposeNotifierProvider<DocumentScanController, DocumentScanState>(
      DocumentScanController.new,
    );

abstract class DocumentScanner {
  Future<List<String>> scanPages();
}

abstract class DocumentScanComposer {
  Future<String> composeDocument(List<String> pagePaths);
}

abstract class DocumentImportPicker {
  Future<String?> pickDocument();
}

class SystemDocumentScanner implements DocumentScanner {
  const SystemDocumentScanner();

  @override
  Future<List<String>> scanPages() async {
    final pagePaths = await CunningDocumentScanner.getPictures();
    if (pagePaths == null) {
      return const <String>[];
    }

    return pagePaths
        .where((path) => path.trim().isNotEmpty)
        .toList(growable: false);
  }
}

class PdfDocumentScanComposer implements DocumentScanComposer {
  const PdfDocumentScanComposer({
    AppTemporaryFiles temporaryFiles = const AppTemporaryFiles(),
  }) : _temporaryFiles = temporaryFiles;

  final AppTemporaryFiles _temporaryFiles;

  /// Page format for a scanned image: A4 width, the image's aspect ratio and
  /// no margins, so the image fills the whole page without a white border.
  @visibleForTesting
  static PdfPageFormat pageFormatForImage(int width, int height) {
    if (width <= 0 || height <= 0) {
      return PdfPageFormat(
        PdfPageFormat.a4.width,
        PdfPageFormat.a4.height,
        marginAll: 0,
      );
    }

    return PdfPageFormat(
      PdfPageFormat.a4.width,
      PdfPageFormat.a4.width * height / width,
      marginAll: 0,
    );
  }

  /// Builds a PDF with one borderless page per image, in the given order.
  @visibleForTesting
  pw.Document buildDocument(List<pw.ImageProvider> images) {
    final pdf = pw.Document();
    for (final image in images) {
      pdf.addPage(
        pw.Page(
          pageFormat: pageFormatForImage(image.width ?? 0, image.height ?? 0),
          margin: pw.EdgeInsets.zero,
          build: (context) => pw.Image(image, fit: pw.BoxFit.fill),
        ),
      );
    }
    return pdf;
  }

  @override
  Future<String> composeDocument(List<String> pagePaths) async {
    if (pagePaths.isEmpty) {
      throw const DocumentsFailure('No scanned pages available.');
    }

    final images = <pw.ImageProvider>[];
    for (final pagePath in pagePaths) {
      final pageBytes = await File(pagePath).readAsBytes();
      images.add(pw.MemoryImage(pageBytes));
    }
    final pdf = buildDocument(images);

    final directory = await _temporaryFiles.directory();
    final file = File(
      '${directory.path}/scan-${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    await file.writeAsBytes(await pdf.save(), flush: true);
    return file.path;
  }
}

class SystemDocumentImportPicker implements DocumentImportPicker {
  const SystemDocumentImportPicker({
    AppTemporaryFiles temporaryFiles = const AppTemporaryFiles(),
  }) : _temporaryFiles = temporaryFiles;

  final AppTemporaryFiles _temporaryFiles;

  @override
  Future<String?> pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: true,
      type: FileType.any,
    );
    if (result == null || result.files.isEmpty) {
      return null;
    }

    final selectedFile = result.files.first;
    final selectedPath = selectedFile.path?.trim();
    if (selectedPath != null && selectedPath.isNotEmpty) {
      return selectedPath;
    }

    final bytes = selectedFile.bytes;
    if (bytes == null || bytes.isEmpty) {
      return null;
    }

    final directory = await _temporaryFiles.directory();
    final fileName = selectedFile.name.trim().isEmpty
        ? 'imported-document-${DateTime.now().millisecondsSinceEpoch}'
        : selectedFile.name.trim();
    final file = File(
      '${directory.path}/${DateTime.now().millisecondsSinceEpoch}-$fileName',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}

class DocumentScanController extends AutoDisposeNotifier<DocumentScanState> {
  @override
  DocumentScanState build() => const DocumentScanState();

  void updateTitle(String value) {
    state = state.copyWith(title: value);
  }

  void importDocument(String filePath) {
    final normalizedPath = filePath.trim();
    if (normalizedPath.isEmpty || state.isBusy) {
      return;
    }

    state = state.copyWith(
      pagePaths: const <String>[],
      importedDocumentPath: normalizedPath,
      title: _defaultTitleFromPath(normalizedPath),
      clearUploadStatus: true,
    );
  }

  Future<bool> pickDocument() async {
    if (state.isBusy) {
      return false;
    }

    final selectedPath = await ref
        .read(documentImportPickerProvider)
        .pickDocument();
    if (selectedPath == null || selectedPath.trim().isEmpty) {
      return false;
    }

    importDocument(selectedPath);
    return true;
  }

  void removePageAt(int index) {
    if (index < 0 || index >= state.pagePaths.length || state.isBusy) {
      return;
    }

    final nextPages = [...state.pagePaths]..removeAt(index);
    state = state.copyWith(pagePaths: nextPages);
  }

  void removeImportedDocument() {
    if (!state.hasImportedDocument || state.isBusy) {
      return;
    }

    state = state.copyWith(
      clearImportedDocument: true,
      clearUploadStatus: true,
    );
  }

  Future<void> scanPages({bool replaceExisting = false}) async {
    if (state.isBusy) {
      return;
    }

    state = state.copyWith(isScanning: true, clearUploadStatus: true);

    try {
      final scannedPages = await ref.read(documentScannerProvider).scanPages();
      if (scannedPages.isEmpty) {
        return;
      }

      state = state.copyWith(
        pagePaths: replaceExisting
            ? scannedPages
            : state.hasImportedDocument
            ? scannedPages
            : [...state.pagePaths, ...scannedPages],
        clearImportedDocument: true,
      );
    } finally {
      state = state.copyWith(isScanning: false);
    }
  }

  Future<String> upload() async {
    if (!state.hasContent) {
      throw const DocumentsFailure('No scanned pages available.');
    }

    state = state.copyWith(uploadStatus: const AsyncLoading<String>());

    final importedPath = state.importedDocumentPath;
    String? composedPath;
    final result = await AsyncValue.guard<String>(() async {
      final filePath =
          importedPath ??
          (composedPath = await ref
              .read(documentScanComposerProvider)
              .composeDocument(state.pagePaths));
      return ref
          .read(documentsRepositoryProvider)
          .uploadDocument(filePath: filePath, title: state.title);
    });

    final temporaryFiles = ref.read(appTemporaryFilesProvider);
    final composedFilePath = composedPath;
    if (composedFilePath != null) {
      await temporaryFiles.delete(composedFilePath);
    } else if (importedPath != null &&
        result.hasValue &&
        await temporaryFiles.contains(importedPath)) {
      await temporaryFiles.delete(importedPath);
    }

    state = state.copyWith(uploadStatus: result);

    if (result.hasValue) {
      ref.invalidate(recentUploadsProvider);
      ref.invalidate(documentsPageProvider);
      return result.requireValue;
    }

    throw result.error!;
  }

  String _defaultTitleFromPath(String filePath) {
    final fileName = Uri.file(filePath).pathSegments.last;
    if (fileName.isEmpty) {
      return '';
    }

    const extension = '.pdf';
    if (fileName.toLowerCase().endsWith(extension)) {
      return fileName.substring(0, fileName.length - extension.length);
    }

    return fileName;
  }
}

class DocumentScanState {
  const DocumentScanState({
    this.pagePaths = const <String>[],
    this.importedDocumentPath,
    this.title = '',
    this.isScanning = false,
    this.uploadStatus = const AsyncData<String>(''),
  });

  final List<String> pagePaths;
  final String? importedDocumentPath;
  final String title;
  final bool isScanning;
  final AsyncValue<String> uploadStatus;

  bool get hasPages => pagePaths.isNotEmpty;
  bool get hasImportedDocument =>
      importedDocumentPath != null && importedDocumentPath!.isNotEmpty;
  bool get hasContent => hasPages || hasImportedDocument;
  bool get isUploading => uploadStatus.isLoading;
  bool get isBusy => isScanning || isUploading;

  DocumentScanState copyWith({
    List<String>? pagePaths,
    String? importedDocumentPath,
    String? title,
    bool? isScanning,
    AsyncValue<String>? uploadStatus,
    bool clearUploadStatus = false,
    bool clearImportedDocument = false,
  }) {
    return DocumentScanState(
      pagePaths: pagePaths ?? this.pagePaths,
      importedDocumentPath: clearImportedDocument
          ? null
          : importedDocumentPath ?? this.importedDocumentPath,
      title: title ?? this.title,
      isScanning: isScanning ?? this.isScanning,
      uploadStatus: clearUploadStatus
          ? const AsyncData<String>('')
          : uploadStatus ?? this.uploadStatus,
    );
  }
}
