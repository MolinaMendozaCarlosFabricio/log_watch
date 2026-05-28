import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/auth/domain/entities/token_entity.dart';
import 'package:log_watch/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase({
    required this.repository
  });

  Future<Result<TokenEntity>> call(String email, String password){
    return repository.login(email, password);
  }
}