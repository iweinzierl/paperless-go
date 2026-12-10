// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:paperless_ngx_app/src/debug/screenshot_harness.dart';
import 'package:paperless_ngx_app/src/core/data/local/app_temporary_files.dart';
import 'package:paperless_ngx_app/src/core/network/client_certificate_http_overrides.dart';
import 'package:paperless_ngx_app/src/core/providers/shared_preferences_provider.dart';
import 'package:paperless_ngx_app/src/features/auth/data/local/auth_token_storage.dart';
import 'package:paperless_ngx_app/src/features/auth/data/local/connection_secrets_storage.dart';
import 'package:paperless_ngx_app/src/features/documents/data/repositories/documents_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:paperless_ngx_app/src/app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  await Hive.initFlutter();
  await const AppTemporaryFiles().clear();

  final sharedPreferences = await SharedPreferences.getInstance();
  final authTokenStorage = await AuthTokenStorage.load(
    const FlutterSecureStorage(),
    sharedPreferences,
  );
  final connectionSecretsStorage = await ConnectionSecretsStorage.load(
    const FlutterSecureStorage(),
    sharedPreferences,
  );
  applyClientCertificate(connectionSecretsStorage.clientCertificate);
  final screenshotScenario = maybeParseScreenshotScenario(
    sharedPreferences.getString(screenshotScenarioPreferenceKey),
  );
  final screenshotDataSource = maybeParseScreenshotDataSource(
    sharedPreferences.getString(screenshotDataSourcePreferenceKey),
  );
  final screenshotLanguageCode =
      sharedPreferences.getString('app_behavior.app_language') ?? 'en';
  final overrides = <Override>[
    sharedPreferencesProvider.overrideWithValue(sharedPreferences),
    authTokenStorageProvider.overrideWithValue(authTokenStorage),
    connectionSecretsStorageProvider.overrideWithValue(
      connectionSecretsStorage,
    ),
    if (screenshotScenario != null &&
        screenshotDataSource == ScreenshotDataSource.mock)
      documentsRepositoryProvider.overrideWithValue(
        ScreenshotDocumentsRepository(languageCode: screenshotLanguageCode),
      ),
  ];

  runApp(
    ProviderScope(
      overrides: overrides,
      child: screenshotScenario == null
          ? const PaperlessNgxApp()
          : ScreenshotHarnessApp(
              scenario: screenshotScenario,
              dataSource: screenshotDataSource,
            ),
    ),
  );
}
