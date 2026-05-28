import 'package:flutter/material.dart';
import 'package:log_watch/core/navigation/app_router.dart';
import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/navigation/route_names.dart';
import 'package:log_watch/core/session/session_provider.dart';
import 'package:log_watch/features/auth/presentation/pages/login_page.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final navigationService = context.read<NavigationService>();
    final sessionProvider = context.watch<SessionProvider>();
    return MaterialApp(
      title: 'Log Watch',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigationService.navigatorKey,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: sessionProvider.isAuthenticated ? RouteNames.logs : RouteNames.login,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(centerTitle: true),
        inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder())
      )
    );
  }
}