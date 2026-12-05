import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paperless_ngx_app/src/features/auth/domain/models/paperless_auth_session.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';

void main() {
  group('DocumentsRepository search', () {
    late _FakeHttpClientAdapter adapter;
    late DocumentsRepository repository;

    setUp(() {
      final dio = Dio();
      adapter = _FakeHttpClientAdapter();
      dio.httpClientAdapter = adapter;
      repository = DocumentsRepository(
        dio: dio,
        session: const PaperlessAuthSession(
          serverUrl: 'https://example.com/paperless/',
          username: 'jane',
          password: 'secret',
          authToken: 'token-123',
        ),
      );
    });

    test('sends a trimmed term as title_content', () async {
      adapter.enqueueEmptyPage();

      await repository.fetchDocuments(titleFilter: '  invoice 4711 ');

      final queryParameters = adapter.requests.single.uri.queryParameters;
      expect(queryParameters['title_content'], 'invoice 4711');
      expect(queryParameters.containsKey('title__icontains'), isFalse);
    });

    test('sends no search parameter for an empty term', () async {
      adapter.enqueueEmptyPage();

      await repository.fetchDocuments(titleFilter: '');

      final queryParameters = adapter.requests.single.uri.queryParameters;
      expect(queryParameters.containsKey('title_content'), isFalse);
      expect(queryParameters.containsKey('title__icontains'), isFalse);
    });

    test('sends no search parameter for a whitespace-only term', () async {
      adapter.enqueueEmptyPage();

      await repository.fetchDocuments(titleFilter: '   ');

      final queryParameters = adapter.requests.single.uri.queryParameters;
      expect(queryParameters.containsKey('title_content'), isFalse);
      expect(queryParameters.containsKey('title__icontains'), isFalse);
    });

    test('sends the term together with all other filters', () async {
      adapter.enqueueEmptyPage();

      await repository.fetchDocuments(
        page: 3,
        pageSize: 50,
        ordering: 'title',
        titleFilter: 'invoice',
        tagIds: const <int>[4, 7],
        isInInbox: true,
        correspondentId: 12,
        documentTypeId: 5,
        createdFrom: '2024-01-01',
        createdTo: '2024-12-31',
      );

      expect(adapter.requests.single.uri.queryParameters, <String, String>{
        'page': '3',
        'page_size': '50',
        'ordering': 'title',
        'truncate_content': 'true',
        'title_content': 'invoice',
        'tags__id__all': '4,7',
        'is_in_inbox': 'true',
        'correspondent__id': '12',
        'document_type__id': '5',
        'created__date__gte': '2024-01-01',
        'created__date__lte': '2024-12-31',
      });
    });

    test('fetchAllDocuments sends title_content on every page', () async {
      adapter.enqueueJson(
        body: <String, Object?>{
          'count': 2,
          'results': <Object?>[_documentJson(1)],
        },
      );
      adapter.enqueueJson(
        body: <String, Object?>{
          'count': 2,
          'results': <Object?>[_documentJson(2)],
        },
      );

      final documents = await repository.fetchAllDocuments(
        pageSize: 1,
        titleFilter: ' invoice ',
      );

      expect(documents, hasLength(2));
      expect(adapter.requests, hasLength(2));
      for (final request in adapter.requests) {
        expect(request.uri.queryParameters['title_content'], 'invoice');
        expect(
          request.uri.queryParameters.containsKey('title__icontains'),
          isFalse,
        );
      }
      expect(adapter.requests.first.uri.queryParameters['page'], '1');
      expect(adapter.requests.last.uri.queryParameters['page'], '2');
    });
  });
}

Map<String, Object?> _documentJson(int id) {
  return <String, Object?>{'id': id, 'title': 'Invoice $id', 'tags': <int>[]};
}

class _FakeHttpClientAdapter implements HttpClientAdapter {
  final List<ResponseBody> _queuedResponses = <ResponseBody>[];

  final List<RequestOptions> requests = <RequestOptions>[];

  void enqueueEmptyPage() {
    enqueueJson(body: <String, Object?>{'count': 0, 'results': <Object?>[]});
  }

  void enqueueJson({required Map<String, Object?> body, int statusCode = 200}) {
    _queuedResponses.add(
      ResponseBody.fromBytes(
        utf8.encode(jsonEncode(body)),
        statusCode,
        headers: <String, List<String>>{
          Headers.contentTypeHeader: <String>[Headers.jsonContentType],
        },
      ),
    );
  }

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions requestOptions,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(requestOptions);
    if (_queuedResponses.isEmpty) {
      throw StateError('No fake response enqueued.');
    }

    return _queuedResponses.removeAt(0);
  }
}
