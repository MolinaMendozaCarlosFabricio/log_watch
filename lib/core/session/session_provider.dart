import 'package:flutter/cupertino.dart';
import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/navigation/route_names.dart';
import 'package:log_watch/core/session/session_manager.dart';

class SessionProvider extends ChangeNotifier {
  final SessionManager sessionManager;
  final NavigationService navigationService;
  String? _token;
  String? get token => _token;
  bool get isAuthenticated => _token != null;

  SessionProvider({
    required this.sessionManager,
    required this.navigationService,
  });

  Future<void> loadSession() async {
    _token = await sessionManager.getToken();
    notifyListeners();
  }

  Future<void> saveToken(String token) async{
    await sessionManager.saveToken(token);
    _token = token;
    notifyListeners();
  }

  Future<void> logout() async {
    await sessionManager.clearSession();
    _token = null;

    navigationService.pushReplacementNamed(RouteNames.login);
    notifyListeners();
  }
}