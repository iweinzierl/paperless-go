import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paperless_ngx_app/src/core/data/local/app_temporary_files.dart';
import 'package:paperless_ngx_app/src/core/network/dio_image.dart';
import 'package:paperless_ngx_app/src/core/network/dio_provider.dart';
import 'package:paperless_ngx_app/src/features/auth/domain/models/custom_headers.dart';
import 'package:paperless_ngx_app/src/features/auth/domain/models/paperless_auth_session.dart';
import 'package:paperless_ngx_app/src/features/auth/presentation/controllers/auth_session_controller.dart';
import 'package:paperless_ngx_app/src/features/auth/presentation/providers/custom_headers_provider.dart';
import 'package:paperless_ngx_app/src/features/documents/data/query/paperless_saved_view_query_parameters.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_custom_field.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_document.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_document_page.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_filter_option.dart';
import 'package:paperless_ngx_app/src/features/documents/domain/models/paperless_saved_view.dart';

final documentsRepositoryProvider = Provider<DocumentsRepository>((ref) {
  final session = ref.watch(authSessionProvider);

  return DocumentsRepository(
    dio: ref.watch(dioProvider),
    session: session,
    temporaryFiles: ref.watch(appTemporaryFilesProvider),
    customHeaders: ref.watch(customHeadersProvider),
  );
});

class DocumentsRepository {
  const DocumentsRepository({
    required Dio dio,
    required PaperlessAuthSession session,
    AppTemporaryFiles temporaryFiles = const AppTemporaryFiles(),
    Map<String, String> customHeaders = const <String, String>{},
  }) : _dio = dio,
       _session = session,
       _temporaryFiles = temporaryFiles,
       _customHeaders = customHeaders;

  final Dio _dio;
  final PaperlessAuthSession _session;
  final AppTemporaryFiles _temporaryFiles;

  // Only needed for requests that don't go through [_dio], which adds the
  // custom headers itself.
  final Map<String, String> _customHeaders;

  Future<List<PaperlessDocument>> fetchRecentUploads() async {
    final page = await fetchDocuments(ordering: '-added');
    return page.results;
  }

  Future<PaperlessDocument> fetchDocument(int documentId) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/$documentId/');
    final response = await _dio.getUri(
      apiUri.replace(
        queryParameters: const <String, String>{'full_perms': 'true'},
      ),
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    return PaperlessDocument.fromJson(_asJsonMap(response.data));
  }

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
    final token = _requireAuthToken();
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/$documentId/');
    final response = await _dio.patchUri(
      apiUri,
      data: <String, Object?>{
        'title': title.trim(),
        'created': created?.trim().isEmpty == true ? null : created?.trim(),
        'correspondent': correspondentId,
        'document_type': documentTypeId,
        'storage_path': storagePathId,
        'tags': tagIds,
        if (customFields != null)
          'custom_fields': customFields
              .map((field) => field.toJson())
              .toList(growable: false),
      },
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    return PaperlessDocument.fromJson(_asJsonMap(response.data));
  }

  Future<void> deleteDocument({required int documentId}) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/$documentId/');
    await _dio.deleteUri(
      apiUri,
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );
  }

  Future<String> uploadDocument({
    required String filePath,
    String? title,
  }) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/post_document/');

    try {
      final response = await _dio.postUri(
        apiUri,
        data: FormData.fromMap(<String, Object>{
          'document': await MultipartFile.fromFile(
            filePath,
            filename: _fileNameFromPath(filePath),
          ),
          if (title != null && title.trim().isNotEmpty) 'title': title.trim(),
        }),
        options: Options(
          headers: <String, Object>{'Authorization': 'Token $token'},
        ),
      );

      final data = response.data;
      if (data is String && data.trim().isNotEmpty) {
        return data.trim();
      }

      if (data is num) {
        return data.toString();
      }

      throw const DocumentsFailure(
        'The server returned an unexpected upload response.',
      );
    } on DioException catch (error) {
      throw _uploadFailureFromDio(error);
    }
  }

  Future<PaperlessDocumentPage> fetchDocuments({
    int page = 1,
    int pageSize = 20,
    String ordering = '-created',
    String titleFilter = '',
    List<int> tagIds = const <int>[],
    bool? isInInbox,
    int? correspondentId,
    int? documentTypeId,
    String? createdFrom,
    String? createdTo,
  }) async {
    return _fetchDocumentsWithQueryParameters(
      page: page,
      pageSize: pageSize,
      ordering: ordering,
      additionalQueryParameters: <String, String>{
        if (titleFilter.trim().isNotEmpty) 'title_content': titleFilter.trim(),
        if (tagIds.isNotEmpty) 'tags__id__all': tagIds.join(','),
        if (isInInbox != null) 'is_in_inbox': isInInbox.toString(),
        if (correspondentId != null)
          'correspondent__id': correspondentId.toString(),
        if (documentTypeId != null)
          'document_type__id': documentTypeId.toString(),
        if (createdFrom != null && createdFrom.trim().isNotEmpty)
          'created__date__gte': createdFrom.trim(),
        if (createdTo != null && createdTo.trim().isNotEmpty)
          'created__date__lte': createdTo.trim(),
      },
    );
  }

  Future<PaperlessDocumentPage> fetchDocumentsForSavedView({
    required PaperlessSavedView savedView,
    int page = 1,
    int pageSize = 20,
  }) {
    final ordering = savedView.sortReverse
        ? '-${savedView.sortField}'
        : savedView.sortField;

    return _fetchDocumentsWithQueryParameters(
      page: page,
      pageSize: pageSize,
      ordering: ordering,
      additionalQueryParameters: queryParametersFromSavedViewFilterRules(
        savedView.filterRules,
      ),
    );
  }

  Future<int> fetchSavedViewDocumentCount({
    required PaperlessSavedView savedView,
  }) async {
    final page = await fetchDocumentsForSavedView(
      savedView: savedView,
      pageSize: 1,
    );
    return page.count;
  }

  Future<PaperlessDocumentPage> _fetchDocumentsWithQueryParameters({
    required int page,
    required int pageSize,
    required String ordering,
    Map<String, String> additionalQueryParameters = const <String, String>{},
  }) async {
    final token = _session.authToken;
    if (token == null || token.isEmpty) {
      throw const DocumentsFailure('No authenticated session found.');
    }

    final apiUri = Uri.parse(_session.serverUrl).resolve('api/documents/');
    final response = await _dio.getUri(
      apiUri.replace(
        queryParameters: <String, String>{
          'page': page.toString(),
          'page_size': pageSize.toString(),
          'ordering': ordering,
          'truncate_content': 'true',
          ...additionalQueryParameters,
        },
      ),
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    final payload = _asJsonMap(response.data);
    return PaperlessDocumentPage.fromJson(payload);
  }

  Future<List<PaperlessDocument>> fetchAllDocuments({
    int pageSize = 100,
    String ordering = '-created',
    String titleFilter = '',
    List<int> tagIds = const <int>[],
    bool? isInInbox,
    int? correspondentId,
    int? documentTypeId,
    String? createdFrom,
    String? createdTo,
  }) async {
    final documents = <PaperlessDocument>[];
    var page = 1;
    var totalCount = 0;

    do {
      final currentPage = await fetchDocuments(
        page: page,
        pageSize: pageSize,
        ordering: ordering,
        titleFilter: titleFilter,
        tagIds: tagIds,
        isInInbox: isInInbox,
        correspondentId: correspondentId,
        documentTypeId: documentTypeId,
        createdFrom: createdFrom,
        createdTo: createdTo,
      );
      totalCount = currentPage.count;
      documents.addAll(currentPage.results);
      page += 1;
    } while (documents.length < totalCount);

    return documents.toList(growable: false);
  }

  Future<List<PaperlessFilterOption>> fetchTagOptions() {
    return _fetchFilterOptions(endpoint: 'tags/');
  }

  Future<List<PaperlessFilterOption>> fetchCorrespondentOptions() {
    return _fetchFilterOptions(endpoint: 'correspondents/');
  }

  Future<List<PaperlessFilterOption>> fetchDocumentTypeOptions() {
    return _fetchFilterOptions(endpoint: 'document_types/');
  }

  Future<List<PaperlessFilterOption>> fetchStoragePathOptions() {
    return _fetchFilterOptions(endpoint: 'storage_paths/');
  }

  Future<List<PaperlessCustomField>> fetchCustomFieldDefinitions() {
    return _fetchCustomFields(endpoint: 'custom_fields/');
  }

  Future<List<PaperlessSavedView>> fetchSavedViews() async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(_session.serverUrl).resolve('api/saved_views/');
    final response = await _dio.getUri(
      apiUri.replace(
        queryParameters: const <String, String>{
          'page': '1',
          'page_size': '1000',
        },
      ),
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    final payload = _asJsonMap(response.data);
    final results = payload['results'] as List<dynamic>? ?? const <dynamic>[];

    return results
        .whereType<Map>()
        .map(
          (item) => PaperlessSavedView.fromJson(
            item.map((key, value) => MapEntry(key.toString(), value)),
          ),
        )
        .toList(growable: false);
  }

  Future<PaperlessFilterOption> createTag({required String name}) {
    return _createFilterOption(endpoint: 'tags/', name: name);
  }

  Future<PaperlessFilterOption> updateTag({
    required int tagId,
    required String name,
  }) {
    return _updateFilterOption(endpoint: 'tags/$tagId/', name: name);
  }

  Future<void> deleteTag({required int tagId}) {
    return _deleteFilterOption(endpoint: 'tags/$tagId/');
  }

  Future<PaperlessFilterOption> createCorrespondent({required String name}) {
    return _createFilterOption(endpoint: 'correspondents/', name: name);
  }

  Future<PaperlessFilterOption> updateCorrespondent({
    required int correspondentId,
    required String name,
  }) {
    return _updateFilterOption(
      endpoint: 'correspondents/$correspondentId/',
      name: name,
    );
  }

  Future<void> deleteCorrespondent({required int correspondentId}) {
    return _deleteFilterOption(endpoint: 'correspondents/$correspondentId/');
  }

  Future<PaperlessFilterOption> createDocumentType({required String name}) {
    return _createFilterOption(endpoint: 'document_types/', name: name);
  }

  Future<PaperlessFilterOption> updateDocumentType({
    required int documentTypeId,
    required String name,
  }) {
    return _updateFilterOption(
      endpoint: 'document_types/$documentTypeId/',
      name: name,
    );
  }

  Future<void> deleteDocumentType({required int documentTypeId}) {
    return _deleteFilterOption(endpoint: 'document_types/$documentTypeId/');
  }

  Future<String> downloadDocumentToTemporaryFile({
    required PaperlessDocument document,
    bool original = false,
  }) async {
    return _downloadFileToTemporaryDirectory(
      document: document,
      endpoint: 'download/',
      original: original,
    );
  }

  Future<String> downloadPreviewToTemporaryFile({
    required PaperlessDocument document,
    bool original = false,
  }) async {
    return _downloadFileToTemporaryDirectory(
      document: document,
      endpoint: 'preview/',
      original: original,
    );
  }

  Uri buildDocumentThumbnailUri(int documentId) {
    return Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/$documentId/thumb/');
  }

  Uri buildDocumentPreviewUri({
    required int documentId,
    bool original = false,
  }) {
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/$documentId/preview/');
    return apiUri.replace(
      queryParameters: <String, String>{if (original) 'original': 'true'},
    );
  }

  ImageProvider<Object>? buildDocumentThumbnailImageProvider(int documentId) {
    return null;
  }

  Widget? buildDocumentThumbnailWidget(PaperlessDocument document) {
    return null;
  }

  /// The thumbnail as an image that is loaded with the app's own HTTP client,
  /// so that it follows every change of the custom headers and of the client
  /// certificate at once.
  ImageProvider<Object> buildDocumentThumbnailNetworkImage(int documentId) {
    return DioImage(
      _dio,
      buildDocumentThumbnailUri(documentId),
      headers: buildAuthenticatedHeaders(),
    );
  }

  /// What a cached preview depends on besides its address: every header that
  /// is sent, and the HTTP client, which changes with the client certificate.
  List<Object?> buildPreviewCacheKeyParts() {
    final headers = buildAuthenticatedHeaders();
    final names = headers.keys.toList()..sort();

    return <Object?>[for (final name in names) '$name: ${headers[name]}', _dio];
  }

  Map<String, String> buildAuthenticatedHeaders() {
    final token = _requireAuthToken();
    final headers = <String, String>{'Authorization': 'Token $token'};
    if (!allowsCustomHeaders(Uri.parse(_session.serverUrl))) {
      return headers;
    }

    return withCustomHeaders(headers, _customHeaders);
  }

  Future<String> _downloadFileToTemporaryDirectory({
    required PaperlessDocument document,
    required String endpoint,
    bool original = false,
  }) async {
    final apiUri = Uri.parse(
      _session.serverUrl,
    ).resolve('api/documents/${document.id}/$endpoint');
    final response = await _dio.getUri<List<int>>(
      apiUri.replace(
        queryParameters: <String, String>{if (original) 'original': 'true'},
      ),
      options: Options(
        headers: buildAuthenticatedHeaders(),
        responseType: ResponseType.bytes,
      ),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const DocumentsFailure(
        'The server returned an empty document file.',
      );
    }

    final directory = await _temporaryFiles.directory();
    final fileName = _fileNameFromResponse(response, document);
    final file = File('${directory.path}/$fileName');

    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<List<PaperlessFilterOption>> _fetchFilterOptions({
    required String endpoint,
  }) async {
    final token = _requireAuthToken();

    final apiUri = Uri.parse(_session.serverUrl).resolve('api/$endpoint');
    final response = await _dio.getUri(
      apiUri.replace(
        queryParameters: const <String, String>{
          'page': '1',
          'page_size': '1000',
        },
      ),
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    final payload = _asJsonMap(response.data);
    final results = payload['results'] as List<dynamic>? ?? const <dynamic>[];

    return results
        .whereType<Map>()
        .map(
          (item) => PaperlessFilterOption.fromJson(
            item.map((key, value) => MapEntry(key.toString(), value)),
          ),
        )
        .toList();
  }

  Future<List<PaperlessCustomField>> _fetchCustomFields({
    required String endpoint,
  }) async {
    final token = _requireAuthToken();

    final apiUri = Uri.parse(_session.serverUrl).resolve('api/$endpoint');
    final response = await _dio.getUri(
      apiUri.replace(
        queryParameters: const <String, String>{
          'page': '1',
          'page_size': '1000',
        },
      ),
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    final payload = _asJsonMap(response.data);
    final results = payload['results'] as List<dynamic>? ?? const <dynamic>[];

    return results
        .whereType<Map>()
        .map(
          (item) => PaperlessCustomField.fromJson(
            item.map((key, value) => MapEntry(key.toString(), value)),
          ),
        )
        .toList(growable: false);
  }

  Future<PaperlessFilterOption> _createFilterOption({
    required String endpoint,
    required String name,
  }) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(_session.serverUrl).resolve('api/$endpoint');
    final response = await _dio.postUri(
      apiUri,
      data: <String, Object?>{'name': name.trim()},
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    return PaperlessFilterOption.fromJson(_asJsonMap(response.data));
  }

  Future<PaperlessFilterOption> _updateFilterOption({
    required String endpoint,
    required String name,
  }) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(_session.serverUrl).resolve('api/$endpoint');
    final response = await _dio.patchUri(
      apiUri,
      data: <String, Object?>{'name': name.trim()},
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );

    return PaperlessFilterOption.fromJson(_asJsonMap(response.data));
  }

  Future<void> _deleteFilterOption({required String endpoint}) async {
    final token = _requireAuthToken();
    final apiUri = Uri.parse(_session.serverUrl).resolve('api/$endpoint');
    await _dio.deleteUri(
      apiUri,
      options: Options(
        headers: <String, Object>{'Authorization': 'Token $token'},
      ),
    );
  }

  Map<String, dynamic> _asJsonMap(Object? data) {
    if (data is Map<String, dynamic>) {
      return data;
    }

    if (data is Map) {
      return data.map((key, value) => MapEntry(key.toString(), value));
    }

    throw const DocumentsFailure(
      'The server returned an unexpected document response.',
    );
  }

  String _requireAuthToken() {
    final token = _session.authToken;
    if (token == null || token.isEmpty) {
      throw const DocumentsFailure('No authenticated session found.');
    }

    return token;
  }

  String _fileNameFromResponse(
    Response<List<int>> response,
    PaperlessDocument document,
  ) {
    return downloadFileName(
      contentDisposition: response.headers.value('content-disposition'),
      document: document,
    );
  }

  DocumentsFailure _uploadFailureFromDio(DioException error) {
    final response = error.response;
    final data = response?.data;

    if (data is String && data.trim().isNotEmpty) {
      return DocumentsFailure(data.trim());
    }

    if (data is Map) {
      final values = data.values
          .expand<String>((value) {
            if (value is Iterable) {
              return value.map((item) => item.toString().trim());
            }
            return <String>[value.toString().trim()];
          })
          .where((message) => message.isNotEmpty)
          .toList(growable: false);
      if (values.isNotEmpty) {
        return DocumentsFailure(values.join('\n'));
      }
    }

    return const DocumentsFailure('Could not upload the scanned document.');
  }

  String _fileNameFromPath(String filePath) {
    return Uri.file(filePath).pathSegments.last;
  }
}

/// The name to save a downloaded document under: the one the server sends in
/// the `Content-Disposition` header, or else one made from the document.
///
/// The result is always a plain file name. The header comes from the server,
/// so a name like `../../file` must not lead out of the download directory.
String downloadFileName({
  required String? contentDisposition,
  required PaperlessDocument document,
}) {
  final encodedFileName = RegExp(
    r"filename\*=UTF-8''([^;]+)",
    caseSensitive: false,
  ).firstMatch(contentDisposition ?? '');
  if (encodedFileName != null) {
    final fileName = _plainFileName(_tryDecode(encodedFileName.group(1)!));
    if (fileName != null) {
      return fileName;
    }
  }

  final plainFileName = RegExp(
    r'filename="?([^";]+)"?',
    caseSensitive: false,
  ).firstMatch(contentDisposition ?? '');
  if (plainFileName != null) {
    final fileName = _plainFileName(plainFileName.group(1));
    if (fileName != null) {
      return fileName;
    }
  }

  final baseName =
      _plainFileName(
        document.preferredFileName.replaceAll(RegExp(r'[\\/]'), '_'),
      ) ??
      'document-${document.id}';
  if (baseName.contains('.')) {
    return baseName;
  }

  final extension = switch (document.mimeType) {
    'application/pdf' => '.pdf',
    'text/plain' => '.txt',
    'text/csv' => '.csv',
    _ => '',
  };

  return '$baseName$extension';
}

String? _tryDecode(String encoded) {
  try {
    return Uri.decodeComponent(encoded);
  } on ArgumentError {
    return null;
  }
}

/// Keeps only the last path segment and replaces characters that file systems
/// reject. Returns null when no usable name is left.
String? _plainFileName(String? fileName) {
  if (fileName == null) {
    return null;
  }

  final lastSegment = fileName.split(RegExp(r'[\\/]')).last;
  final sanitized = lastSegment
      .replaceAll(RegExp(r'[\x00-\x1F:*?"<>|]'), '_')
      .trim();
  if (sanitized.isEmpty || sanitized == '.' || sanitized == '..') {
    return null;
  }

  return sanitized;
}

class DocumentsFailure implements Exception {
  const DocumentsFailure(this.message);

  final String message;

  @override
  String toString() => message;
}
