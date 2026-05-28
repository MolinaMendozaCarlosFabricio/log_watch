import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository repository;

  RegisterUsecase({
    required this.repository,
  });

  Future<Result<void>> call(String email, String password) {
    return repository.register(email, password);
  }
}