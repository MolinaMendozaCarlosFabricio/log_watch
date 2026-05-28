import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

abstract class LogsRepository {
  Future<Result<void>> createLog(
      LogEntity log,
      String token,
      );

  Future<Result<List<LogEntity>>> getLogs(
      String token,
      );

  Future<Result<void>> updateLog(
      LogEntity log,
      String token,
      );

  Future<Result<void>> deleteLog(
      int id,
      String token,
      );
}