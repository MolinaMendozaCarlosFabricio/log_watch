import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';
import 'package:log_watch/features/logs/domain/repositories/log_repository.dart';

class GetLogsUsecase {
  final LogsRepository repository;

  GetLogsUsecase({
    required this.repository,
  });

  Future<Result<List<LogEntity>>> call(
      String token,
      ) {
    return repository.getLogs(token);
  }
}