import 'package:log_watch/features/auth/domain/entities/user_entity.dart';

class LoginPageState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  const LoginPageState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  LoginPageState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess
  }) {
    return LoginPageState(
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error,
        isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}