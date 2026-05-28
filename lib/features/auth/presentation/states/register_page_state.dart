import '../../domain/entities/user_entity.dart';

class RegisterPageState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  const RegisterPageState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  RegisterPageState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
  }) {
    return RegisterPageState(
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error,
        isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}