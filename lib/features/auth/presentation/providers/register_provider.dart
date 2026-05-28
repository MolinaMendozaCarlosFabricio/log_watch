import 'package:flutter/material.dart';
import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/navigation/route_names.dart';
import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/auth/domain/usecases/register_usecase.dart';
import 'package:log_watch/features/auth/presentation/states/register_page_state.dart';

class RegisterProvider extends ChangeNotifier {
  final RegisterUsecase registerUsecase;
  final NavigationService navigationService;

  RegisterProvider({
    required this.registerUsecase,
    required this.navigationService,
  });

  RegisterPageState _uiState = const RegisterPageState();
  RegisterPageState get uiState => _uiState;

  Future<void> register(String email, password) async {
    _uiState = _uiState.copyWith(isLoading: true, error: null);
    notifyListeners();

    final result = await registerUsecase(email, password);

    switch(result){
      case Success():
        _uiState = _uiState.copyWith(isLoading: false, isSuccess: true);
        navigationService.pushNamed(RouteNames.login);
        break;
      case Failure():
        _uiState = _uiState.copyWith(isLoading: false, error: 'Error al registrar');
        break;
    }
    notifyListeners();
  }

  void goToLogin() {
    navigationService.pushReplacementNamed(
      RouteNames.login,
    );
  }
}