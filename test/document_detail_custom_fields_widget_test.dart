import 'package:dio/dio.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:paperless_ngx_app/l10n/generated/app_localizations.dart';
import 'package:paperless_ngx_app/src/core/presentation/formatters/timestamp_text.dart';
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
  const editableCapabilities = PaperlessUserCapabilities(
    userId: 7,
    groupIds: <int>[],
    permissionCodenames: <String>{'change_document', 'delete_document'},
    isStaff: false,
    isSuperuser: false,
  );

  const monetaryDefinition = PaperlessCustomField(
    id: 9,
    name: 'Amount Paid',
    dataType: PaperlessCustomFieldDataType.monetary,
    defaultCurrency: 'EUR',
  );

  const documentWithMonetaryField = PaperlessDocument(
    id: 1,
    title: 'Invoice.pdf',
    created: '2026-03-20',
    added: '2026-03-20T12:00:00Z',
    pageCount: 1,
    ownerId: 7,
    customFields: <PaperlessDocumentCustomField>[
      PaperlessDocumentCustomField(field: 9, value: 'EUR1234.50'),
    ],
  );

  Future<void> pumpDocumentPage(
    WidgetTester tester, {
    required PaperlessDocument document,
    required _CapturingDocumentsRepository repository,
    required List<PaperlessCustomField> customFields,
    bool openEditMetadataOnLoad = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 1800);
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
            (ref) async => customFields,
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
            (ref) async => const <PaperlessFilterOption>[],
          ),
        ],
        child: MaterialApp(
          locale: const Locale('de'),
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

  // The detail page keeps animating (loading indicators), so dialogs are
  // advanced with a bounded number of frames instead of pumpAndSettle.
  Future<void> pumpFrames(WidgetTester tester) async {
    for (var index = 0; index < 10; index++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Finder textFieldWithHint(String hintText) {
    return find.byWidgetPredicate(
      (widget) =>
          widget is TextField && widget.decoration?.hintText == hintText,
    );
  }

  Finder textContaining(String value) {
    return find.byWidgetPredicate(
      (widget) => widget is Text && (widget.data?.contains(value) ?? false),
    );
  }

  testWidgets('formats monetary custom field values using the active locale', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithMonetaryField,
      repository: repository,
      customFields: const <PaperlessCustomField>[monetaryDefinition],
    );

    await pumpUntilFound(tester, textContaining('EUR 1.234,50'));

    expect(textContaining('EUR 1.234,50'), findsOneWidget);
  });

  testWidgets('saves split monetary editor values as one API payload field', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithMonetaryField,
      repository: repository,
      customFields: const <PaperlessCustomField>[monetaryDefinition],
      openEditMetadataOnLoad: true,
    );

    final currencyField = textFieldWithHint('EUR');
    final amountField = textFieldWithHint('11.10');

    await pumpUntilFound(tester, currencyField);
    await pumpUntilFound(tester, amountField);

    expect(
      find.descendant(of: amountField, matching: find.text('1.234,50')),
      findsOneWidget,
    );

    await tester.enterText(currencyField, 'CHF');
    await tester.pump();
    await tester.enterText(amountField, '9.876,50');
    await tester.pump();

    await tester.tap(find.widgetWithText(TextButton, 'Speichern'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(repository.savedCustomFields, isNotNull);
    expect(repository.savedCustomFields, hasLength(1));
    expect(repository.savedCustomFields!.single.field, 9);
    expect(repository.savedCustomFields!.single.value, 'CHF9876.50');
  });

  const dateDefinition = PaperlessCustomField(
    id: 11,
    name: 'Due Date',
    dataType: PaperlessCustomFieldDataType.date,
  );

  PaperlessDocument documentWithDateField(String value) {
    return PaperlessDocument(
      id: 2,
      title: 'Contract.pdf',
      created: '2026-03-20',
      added: '2026-03-20T12:00:00Z',
      pageCount: 1,
      ownerId: 7,
      customFields: <PaperlessDocumentCustomField>[
        PaperlessDocumentCustomField(field: 11, value: value),
      ],
    );
  }

  const datePickerButtonKey = ValueKey('custom-field-date-picker-11');

  Finder datePickerButton() => find.byKey(datePickerButtonKey);

  Finder dateTextField() =>
      find.ancestor(of: datePickerButton(), matching: find.byType(TextField));

  Future<void> openDatePicker(WidgetTester tester) async {
    await pumpUntilFound(tester, datePickerButton());
    await tester.ensureVisible(datePickerButton());
    await tester.pump();
    await tester.tap(datePickerButton());
    await pumpFrames(tester);
    expect(find.byType(DatePickerDialog), findsOneWidget);
  }

  Future<void> tapSave(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(TextButton, 'Speichern'));
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('formats date custom field values using the app date format', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithDateField('2026-12-24'),
      repository: repository,
      customFields: const <PaperlessCustomField>[dateDefinition],
    );

    final expected = formatAbsoluteDate(
      DateTime(2026, 12, 24),
      localeName: 'de',
    );
    await pumpUntilFound(tester, find.text(expected));

    expect(find.text(expected), findsOneWidget);
    expect(find.text('2026-12-24'), findsNothing);
  });

  testWidgets('shows unparseable date custom field values unchanged', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithDateField('not-a-date'),
      repository: repository,
      customFields: const <PaperlessCustomField>[dateDefinition],
    );

    await pumpUntilFound(tester, find.text('not-a-date'));

    expect(find.text('not-a-date'), findsOneWidget);
  });

  testWidgets('date custom field editor opens a date picker on the current '
      'value', (WidgetTester tester) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithDateField('2026-12-24'),
      repository: repository,
      customFields: const <PaperlessCustomField>[dateDefinition],
      openEditMetadataOnLoad: true,
    );

    await openDatePicker(tester);

    final dialog = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(dialog.initialDate, DateTime(2026, 12, 24));
  });

  for (final value in <String>['', 'not-a-date']) {
    testWidgets('date custom field picker starts on today when the value is '
        '${value.isEmpty ? 'empty' : 'invalid'}', (WidgetTester tester) async {
      final repository = _CapturingDocumentsRepository();

      await pumpDocumentPage(
        tester,
        document: documentWithDateField(value),
        repository: repository,
        customFields: const <PaperlessCustomField>[dateDefinition],
        openEditMetadataOnLoad: true,
      );

      await openDatePicker(tester);

      final dialog = tester.widget<DatePickerDialog>(
        find.byType(DatePickerDialog),
      );
      expect(dialog.initialDate, DateUtils.dateOnly(DateTime.now()));
    });
  }

  testWidgets('saves picked custom field date as YYYY-MM-DD', (
    WidgetTester tester,
  ) async {
    final repository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithDateField('2026-12-24'),
      repository: repository,
      customFields: const <PaperlessCustomField>[dateDefinition],
      openEditMetadataOnLoad: true,
    );

    await openDatePicker(tester);

    final dialogFinder = find.byType(DatePickerDialog);
    await tester.tap(
      find.descendant(of: dialogFinder, matching: find.text('15')),
    );
    await pumpFrames(tester);
    final okLabel = MaterialLocalizations.of(
      tester.element(dialogFinder),
    ).okButtonLabel;
    await tester.tap(
      find.descendant(of: dialogFinder, matching: find.text(okLabel)),
    );
    await pumpFrames(tester);

    expect(find.byType(DatePickerDialog), findsNothing);
    expect(
      find.descendant(of: dateTextField(), matching: find.text('2026-12-15')),
      findsOneWidget,
    );

    await tapSave(tester);

    expect(repository.savedCustomFields, isNotNull);
    expect(repository.savedCustomFields, hasLength(1));
    expect(repository.savedCustomFields!.single.field, 11);
    expect(repository.savedCustomFields!.single.value, '2026-12-15');
  });

  testWidgets('validates typed date custom field values', (
    WidgetTester tester,
  ) async {
    final invalidRepository = _CapturingDocumentsRepository();

    await pumpDocumentPage(
      tester,
      document: documentWithDateField('2026-12-24'),
      repository: invalidRepository,
      customFields: const <PaperlessCustomField>[dateDefinition],
      openEditMetadataOnLoad: true,
    );

    await pumpUntilFound(tester, dateTextField());
    await pumpFrames(tester);
    await tester.enterText(dateTextField(), '05.01.2026');
    await tester.pump();

    await tapSave(tester);

    expect(
      find.text('Verwende ein gültiges Datum (JJJJ-MM-TT)'),
      findsOneWidget,
    );
    expect(invalidRepository.savedCustomFields, isNull);

    await tester.enterText(dateTextField(), '2026-01-05');
    await tester.pump();

    expect(find.text('Verwende ein gültiges Datum (JJJJ-MM-TT)'), findsNothing);

    await tapSave(tester);

    expect(invalidRepository.savedCustomFields, isNotNull);
    expect(invalidRepository.savedCustomFields!.single.field, 11);
    expect(invalidRepository.savedCustomFields!.single.value, '2026-01-05');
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

  List<PaperlessDocumentCustomField>? savedCustomFields;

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
    savedCustomFields = customFields;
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
