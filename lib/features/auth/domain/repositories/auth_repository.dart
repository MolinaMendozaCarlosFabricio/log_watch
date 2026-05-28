import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/auth/data/datasource/remote/models/token_dto.dart';
import 'package:log_watch/features/auth/domain/entities/token_entity.dart';

abstract class AuthRepository {
  Future<Result<void>> register(String email, String password);
  Future<Result<TokenEntity>> login(String email, String password);
}