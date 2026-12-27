import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paperless_ngx_app/src/core/network/dio_image.dart';

void main() {
  final uri = Uri.parse('https://example.com/api/documents/7/thumb/');

  group('DioImage', () {
    test('is the same image only for the same client and headers', () {
      final dio = Dio();
      const headers = <String, String>{'Authorization': 'Token token-123'};

      expect(
        DioImage(dio, uri, headers: headers),
        DioImage(
          dio,
          uri,
          headers: const <String, String>{'Authorization': 'Token token-123'},
        ),
      );
      expect(
        DioImage(dio, uri, headers: headers).hashCode,
        DioImage(dio, uri, headers: Map<String, String>.of(headers)).hashCode,
      );

      // A new client stands for a new TLS client certificate.
      expect(
        DioImage(dio, uri, headers: headers),
        isNot(DioImage(Dio(), uri, headers: headers)),
      );
      expect(
        DioImage(dio, uri, headers: headers),
        isNot(
          DioImage(
            dio,
            uri,
            headers: const <String, String>{'Authorization': 'Token other'},
          ),
        ),
      );
      expect(
        DioImage(dio, uri, headers: headers),
        isNot(
          DioImage(
            dio,
            Uri.parse('https://example.com/api/documents/8/thumb/'),
            headers: headers,
          ),
        ),
      );
    });

    testWidgets('loads the image with its client and headers', (tester) async {
      final adapter = _FakeHttpClientAdapter(
        (_) => ResponseBody.fromBytes(_onePixelPng, 200),
      );
      final dio = Dio()..httpClientAdapter = adapter;
      final image = DioImage(
        dio,
        uri,
        headers: const <String, String>{'Authorization': 'Token token-123'},
      );

      final info = await tester.runAsync(() => _resolve(image));

      expect(info!.image.width, 1);
      expect(info.image.height, 1);
      expect(adapter.requests.single.uri, uri);
      expect(
        adapter.requests.single.headers['Authorization'],
        'Token token-123',
      );
    });

    testWidgets('reports a failed load and tries again the next time', (
      tester,
    ) async {
      final adapter = _FakeHttpClientAdapter(
        (_) => ResponseBody.fromString('Forbidden', 403),
      );
      final dio = Dio()..httpClientAdapter = adapter;
      final image = DioImage(dio, uri);

      for (var attempt = 1; attempt <= 2; attempt++) {
        final error = await tester.runAsync(() async {
          try {
            await _resolve(image);
            return null;
          } on Object catch (error) {
            // Let the image cache drop the failed load.
            await Future<void>.delayed(Duration.zero);
            return error;
          }
        });

        expect(error, isA<DioException>());
        expect(adapter.requests, hasLength(attempt));
      }
    });
  });
}

Future<ImageInfo> _resolve(ImageProvider<Object> image) {
  final completer = Completer<ImageInfo>();
  image
      .resolve(ImageConfiguration.empty)
      .addListener(
        ImageStreamListener(
          (info, _) {
            if (!completer.isCompleted) {
              completer.complete(info);
            }
          },
          onError: (error, stackTrace) {
            if (!completer.isCompleted) {
              completer.completeError(error, stackTrace);
            }
          },
        ),
      );
  return completer.future;
}

class _FakeHttpClientAdapter implements HttpClientAdapter {
  _FakeHttpClientAdapter(this._respond);

  final ResponseBody Function(RequestOptions requestOptions) _respond;
  final List<RequestOptions> requests = <RequestOptions>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions requestOptions,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(requestOptions);
    return _respond(requestOptions);
  }
}

// A transparent PNG of one pixel.
final _onePixelPng = Uint8List.fromList(<int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);
