import 'dart:async';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// An image that is loaded with the app's own [Dio].
///
/// `Image.network` keeps one HTTP client for the lifetime of the app, so it
/// would go on presenting a TLS client certificate that was removed or
/// replaced. [dio] is made anew when the certificate changes, and it applies
/// the rules for custom headers, such as not following redirects.
@immutable
class DioImage extends ImageProvider<DioImage> {
  const DioImage(this.dio, this.uri, {this.headers = const <String, String>{}});

  final Dio dio;
  final Uri uri;
  final Map<String, String> headers;

  /// The bytes of the image, as the server sent them.
  Future<Uint8List> fetchBytes() async {
    final response = await dio.getUri<List<int>>(
      uri,
      options: Options(headers: headers, responseType: ResponseType.bytes),
    );
    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw StateError('The server returned an empty image for $uri.');
    }

    return bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
  }

  @override
  Future<DioImage> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<DioImage>(this);
  }

  @override
  ImageStreamCompleter loadImage(DioImage key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: _loadCodec(key, decode),
      scale: 1,
      debugLabel: key.uri.toString(),
    );
  }

  Future<ui.Codec> _loadCodec(DioImage key, ImageDecoderCallback decode) async {
    try {
      final buffer = await ui.ImmutableBuffer.fromUint8List(
        await key.fetchBytes(),
      );
      return await decode(buffer);
    } catch (_) {
      // A failed load must not stay in the cache, or the image could never be
      // loaded again.
      scheduleMicrotask(() {
        PaintingBinding.instance.imageCache.evict(key);
      });
      rethrow;
    }
  }

  // The same picture only for the same client and the same headers: an image
  // loaded with other credentials must not be taken from the cache.
  @override
  bool operator ==(Object other) {
    return other is DioImage &&
        identical(other.dio, dio) &&
        other.uri == uri &&
        mapEquals(other.headers, headers);
  }

  @override
  int get hashCode => Object.hash(
    identityHashCode(dio),
    uri,
    Object.hashAllUnordered(
      headers.entries.map((entry) => Object.hash(entry.key, entry.value)),
    ),
  );

  @override
  String toString() => '${objectRuntimeType(this, 'DioImage')}("$uri")';
}
