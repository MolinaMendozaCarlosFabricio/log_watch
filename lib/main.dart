import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:log_watch/app.dart';
import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/network/api_client.dart';
import 'package:log_watch/core/network/api_constants.dart';
import 'package:log_watch/core/session/session_manager.dart';
import 'package:log_watch/core/session/session_provider.dart';
import 'package:log_watch/features/auth/di/auth_module.dart';
import 'package:log_watch/features/logs/di/logs_module.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Navigation
  final navigationService = NavigationService();
  // Session
  final secureStorage = FlutterSecureStorage();
  final sessionManager = SessionManager(secureStorage: secureStorage);
  final sessionProvider = SessionProvider(
      sessionManager: sessionManager,
      navigationService: navigationService
  );
  sessionProvider.loadSession();
  // Network
  final apiClient = ApiClient(baseUrl: ApiConstants.baseUrl);

  runApp(
    MultiProvider(
        providers: [
          Provider.value(value: navigationService),
          ChangeNotifierProvider.value(value: sessionProvider),
          Provider.value(value: apiClient),
          ...AuthModule.providers(apiClient: apiClient, navigationService: navigationService, sessionProvider: sessionProvider),
          ...LogsModule.providers(apiClient: apiClient, sessionProvider: sessionProvider)
        ],
        child: DevicePreview(
            enabled: kIsWeb,
            builder: (context) => const MyApp(
            )
        ),
    )
  );
}