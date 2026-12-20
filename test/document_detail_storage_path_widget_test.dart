import 'dart:async';

import 'package:dio/dio.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:paperless_ngx_app/l10n/generated/app_localizations.dart';
import 'package:paperless_ngx_app/src/core/providers/shared_preferences_provider.dart';
import 'package:paperless_ngx_app/src/features/auth/domain/models/paperless_auth_session.dart';
import 'package:paperless_ngx_app/src/features/auth/domain/models/paperless_user_capabilities.dart';
import 'package:paperless_ngx_app/src/features/auth/presentation/providers/current_user_capabilities_provider.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_custom_field.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_document.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_filter_option.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/pages/document_detail_page.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/providers/document_detail_provider.dart';
import 'package:paperless_ngx_app/src/features/documents/presentation/providers/documents_providers.dart';

void main() {
  const wideSize = Size(1440, 1800);
  const compactSize = Size(400, 900);

  const editableCapabilities = PaperlessUserCapabilities(
    userId: 7,
    groupIds: <int>[],
    permissionCodenames: <String>{'change_document', 'delete_document'},
    isStaff: false,
    isSuperuser: false,
  );

  const storagePaths = <PaperlessFilterOption>[
    PaperlessFilterOption(id: 3, name: 'Taxes'),
    PaperlessFilterOption(id: 5, name: 'Archive'),
  ];

  const documentWithStoragePath = PaperlessDocument(
    id: 1,
    title: 'Invoice.pdf',
    created: '2026-03-20',
    added: '2026-03-20T12:00:00Z',
    pageCount: 2,
    archiveSerialNumber: 42,
    ownerId: 7,
    storagePathId: 3,
  );

  const documentWithoutStoragePath = PaperlessDocument(
    id: 1,
    title: 'Invoice.pdf',
    created: '2026-03-20',
    added: '2026-03-20T12:00:00Z',
    pageCount: 2,
    archiveSerialNumber: 42,
    ownerId: 7,
  );

  Future<void> pumpDocumentPage(
    WidgetTester tester, {
    required PaperlessDocument document,
    required _CapturingDocumentsRepository repository,
    required Future<List<PaperlessFilterOption>> Function() storagePathOptions,
    Size size = wideSize,
    bool openEditMetadataOnLoad = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues(const <String, Object>{});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          documentsRepositoryProvider.overrideWithValue(repository),
          currentUserCapabilitiesProvider.overrideWith(
            (ref) async => editableCapabilities,
          ),
          documentDetailProvider(
            document.id,
          ).overrideWith((ref) async => document),
          customFieldDefinitionsProvider.overrideWith(
            (ref) async => const <PaperlessCustomField>[],
          ),
          tagOptionsProvider.overrideWith(
            (ref) async => const <PaperlessFilterOption>[],
          ),
          correspondentOptionsProvider.overrideWith(
            (ref) async => const <PaperlessFilterOption>[],
          ),
          documentTypeOptionsProvider.overrideWith(
            (ref) async => const <PaperlessFilterOption>[],
          ),
          storagePathOptionsProvider.overrideWith(
            (ref) => storagePathOptions(),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DocumentDetailPage(
            documentId: document.id,
            openEditMetadataOnLoad: openEditMetadataOnLoad,
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  Future<void> pumpUntilFound(
    WidgetTester tester,
    Finder finder, {
    int maxPumps = 20,
  }) async {
    for (var index = 0; index < maxPumps; index++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (finder.evaluate().isNotEmpty) {
        return;
      }
    }

    expect(finder, findsWidgets);
  }

  Future<void> settle(WidgetTester tester) async {
    for (var index = 0; index < 10; index++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// The value text of the detail metadata row whose label is [label].
  Finder metadataRowValue(String label, String value) {
    return find.descendant(
      of: find.ancestor(of: find.text(label), matching: find.byType(Row)),
      matching: find.text(value),
    );
  }

  Finder editFieldSection(String label) {
    return find.ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate(
        (widget) => widget.runtimeType.toString() == '_EditFieldSection',
      ),
    );
  }

  Future<void> scrollIntoView(WidgetTester tester, Finder finder) async {
    final scrollable = find.byType(Scrollable).first;
    for (var index = 0; index < 20 && finder.evaluate().isEmpty; index++) {
      await tester.drag(scrollable, const Offset(0, -300));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(finder, findsWidgets);
    await tester.ensureVisible(finder.first);
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> tapSave(WidgetTester tester) async {
    await settle(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Save'));
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('shows storage path name in wide detail layout', (
    WidgetTester tester,
  ) async {
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () async => storagePaths,
    );

    await pumpUntilFound(tester, metadataRowValue('STORAGE PATH', 'Taxes'));
    expect(metadataRowValue('STORAGE PATH', 'Taxes'), findsOneWidget);
  });

  testWidgets('shows storage path name in compact detail layout', (
    WidgetTester tester,
  ) async {
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () async => storagePaths,
      size: compactSize,
    );
    await settle(tester);

    await scrollIntoView(tester, metadataRowValue('STORAGE PATH', 'Taxes'));
    expect(metadataRowValue('STORAGE PATH', 'Taxes'), findsOneWidget);
  });

  testWidgets('shows no storage path text when document has none', (
    WidgetTester tester,
  ) async {
    await pumpDocumentPage(
      tester,
      document: documentWithoutStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () async => storagePaths,
    );

    await pumpUntilFound(
      tester,
      metadataRowValue('STORAGE PATH', 'No storage path'),
    );
    expect(metadataRowValue('STORAGE PATH', 'No storage path'), findsOneWidget);
  });

  testWidgets('falls back to storage path id when options fail to load', (
    WidgetTester tester,
  ) async {
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () async => throw Exception('forbidden'),
    );

    await pumpUntilFound(tester, metadataRowValue('STORAGE PATH', '3'));
    expect(metadataRowValue('STORAGE PATH', '3'), findsOneWidget);
  });

  testWidgets('saving without changing storage path keeps the existing value', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: repository,
      storagePathOptions: () async => storagePaths,
      openEditMetadataOnLoad: true,
    );

    await pumpUntilFound(tester, editFieldSection('STORAGE PATH'));
    await tapSave(tester);

    expect(repository.saveCalled, isTrue);
    expect(repository.savedStoragePathId, 3);
  });

  testWidgets('selecting a storage path saves its id', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: repository,
      storagePathOptions: () async => storagePaths,
      openEditMetadataOnLoad: true,
    );

    final field = find.descendant(
      of: editFieldSection('STORAGE PATH'),
      matching: find.text('Taxes'),
    );
    await pumpUntilFound(tester, field);
    await tester.tap(field);
    await settle(tester);

    expect(find.text('Select storage path'), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, 'Archive'));
    await settle(tester);

    expect(
      find.descendant(
        of: editFieldSection('STORAGE PATH'),
        matching: find.text('Archive'),
      ),
      findsOneWidget,
    );

    await tapSave(tester);

    expect(repository.saveCalled, isTrue);
    expect(repository.savedStoragePathId, 5);
  });

  testWidgets('clearing storage path saves null', (WidgetTester tester) async {
    final repository = _CapturingDocumentsRepository();
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: repository,
      storagePathOptions: () async => storagePaths,
      size: compactSize,
      openEditMetadataOnLoad: true,
    );

    final field = find.descendant(
      of: editFieldSection('STORAGE PATH'),
      matching: find.text('Taxes'),
    );
    await pumpUntilFound(tester, field);
    await tester.ensureVisible(field);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(field);
    await settle(tester);

    await tester.tap(find.widgetWithText(ListTile, 'No storage path'));
    await settle(tester);

    await tapSave(tester);

    expect(repository.saveCalled, isTrue);
    expect(repository.savedStoragePathId, isNull);
  });

  testWidgets('storage path sheet has no create action', (
    WidgetTester tester,
  ) async {
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () async => storagePaths,
      openEditMetadataOnLoad: true,
    );

    final storagePathField = find.descendant(
      of: editFieldSection('STORAGE PATH'),
      matching: find.text('Taxes'),
    );
    await pumpUntilFound(tester, storagePathField);
    await tester.tap(storagePathField);
    await settle(tester);

    final sheet = find.byType(BottomSheet);
    expect(sheet, findsOneWidget);
    expect(find.text('Select storage path'), findsOneWidget);
    expect(
      find.descendant(
        of: sheet,
        matching: find.byIcon(Icons.add_circle_outline),
      ),
      findsNothing,
    );

    await tester.tap(find.widgetWithText(TextButton, 'Cancel').last);
    await settle(tester);
    expect(find.byType(BottomSheet), findsNothing);

    final documentTypeField = find.descendant(
      of: editFieldSection('DOCUMENT TYPE'),
      matching: find.text('No document type'),
    );
    await tester.tap(documentTypeField);
    await settle(tester);

    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text('New document type'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('editor shows storage path error state and keeps value on save', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: repository,
      storagePathOptions: () async => throw Exception('forbidden'),
      openEditMetadataOnLoad: true,
    );

    await pumpUntilFound(tester, find.text('Could not load storage paths.'));
    expect(
      find.descendant(
        of: editFieldSection('STORAGE PATH'),
        matching: find.text('Could not load storage paths.'),
      ),
      findsOneWidget,
    );

    await tapSave(tester);

    expect(repository.saveCalled, isTrue);
    expect(repository.savedStoragePathId, 3);
  });

  testWidgets('editor shows storage path loading state', (
    WidgetTester tester,
  ) async {
    final pending = Completer<List<PaperlessFilterOption>>();
    await pumpDocumentPage(
      tester,
      document: documentWithStoragePath,
      repository: _CapturingDocumentsRepository(),
      storagePathOptions: () => pending.future,
      openEditMetadataOnLoad: true,
    );

    await pumpUntilFound(tester, editFieldSection('STORAGE PATH'));
    expect(
      find.descendant(
        of: editFieldSection('STORAGE PATH'),
        matching: find.byType(LinearProgressIndicator),
      ),
      findsOneWidget,
    );
  });
}

class _CapturingDocumentsRepository extends DocumentsRepository {
  _CapturingDocumentsRepository()
    : super(
        dio: Dio(),
        session: const PaperlessAuthSession(
          serverUrl: 'https://example.com/paperless/',
          username: 'jane.doe',
          password: 'secret',
          authToken: 'token-123',
        ),
      );

  bool saveCalled = false;
  int? savedStoragePathId;

  @override
  Future<List<PaperlessFilterOption>> fetchTagOptions() async {
    return const <PaperlessFilterOption>[];
  }

  @override
  Future<List<PaperlessFilterOption>> fetchCorrespondentOptions() async {
    return const <PaperlessFilterOption>[];
  }

  @override
  Future<List<PaperlessFilterOption>> fetchDocumentTypeOptions() async {
    return const <PaperlessFilterOption>[];
  }

  @override
  Future<List<PaperlessFilterOption>> fetchStoragePathOptions() async {
    return const <PaperlessFilterOption>[];
  }

  @override
  Widget? buildDocumentThumbnailWidget(PaperlessDocument document) {
    return const SizedBox.shrink();
  }

  @override
  Future<PaperlessDocument> updateDocumentMetadata({
    required int documentId,
    required String title,
    String? created,
    int? correspondentId,
    int? documentTypeId,
    int? storagePathId,
    required List<int> tagIds,
    List<PaperlessDocumentCustomField>? customFields,
  }) async {
    saveCalled = true;
    savedStoragePathId = storagePathId;
    return PaperlessDocument(
      id: documentId,
      title: title,
      created: created,
      correspondentId: correspondentId,
      documentTypeId: documentTypeId,
      storagePathId: storagePathId,
      tags: tagIds,
      customFields: customFields ?? const <PaperlessDocumentCustomField>[],
      ownerId: 7,
    );
  }
}
