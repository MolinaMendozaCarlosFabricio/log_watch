import 'package:flutter/material.dart';
import 'package:log_watch/core/navigation/route_names.dart';
import 'package:log_watch/features/auth/presentation/pages/login_page.dart';
import 'package:log_watch/features/logs/presentation/pages/logs_page.dart';

import '../../features/auth/presentation/pages/register_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch (settings.name){
      case RouteNames.register:
        return MaterialPageRoute(
            builder: (_) => const RegisterPage()
        );
      case RouteNames.login:
        return MaterialPageRoute(
            builder: (_) => const LoginPage()
        );
      case RouteNames.logs:
        return MaterialPageRoute(
            builder: (_) => const LogsPage()
        );
      default:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(
                child: Text("Página no encontrada"),
              ),
            ),
        );
    }
  }
}