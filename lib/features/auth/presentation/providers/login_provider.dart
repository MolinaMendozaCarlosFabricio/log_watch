import 'package:flutter/material.dart';
import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/navigation/route_names.dart';
import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/core/session/session_provider.dart';
import 'package:log_watch/features/auth/domain/usecases/login_usecase.dart';
import 'package:log_watch/features/auth/presentation/states/login_page_state.dart';

class LoginProvider extends ChangeNotifier {
  final LoginUsecase loginUsecase;
  final SessionProvider sessionProvider;
  final NavigationService navigationService;

  LoginProvider({
    required this.loginUsecase,
    required this.sessionProvider,
    required this.navigationService,
  });

  LoginPageState _uiState = const LoginPageState();
  LoginPageState get uiState => _uiState;

  Future<void> login(
      String email,
      String password,
      ) async {
    _uiState = _uiState.copyWith(isLoading: true, error: null);
    notifyListeners();

    final result = await loginUsecase(email, password);

    switch (result) {
      case Success():
        await sessionProvider.saveToken(result.data.token);
        _uiState = _uiState.copyWith(isLoading: false, isSuccess: true);
        navigationService.pushNamed(RouteNames.logs);
        break;

      case Failure():
        _uiState = _uiState.copyWith(isLoading: false, error: result.message);
        break;
    }

    notifyListeners();
  }

  void goToRegister() {
    navigationService.pushReplacementNamed(
      RouteNames.register,
    );
  }
}