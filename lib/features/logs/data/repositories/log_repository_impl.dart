import 'package:log_watch/features/logs/domain/entities/log_entity.dart';
import 'package:log_watch/features/logs/domain/repositories/log_repository.dart';

import '../../../../core/results/results.dart';
import '../datasource/remote/api/logs_api.dart';
import '../datasource/remote/models/log_dto.dart';

class LogsRepositoryImpl
    implements LogsRepository {

  final LogsApi logsApi;

  LogsRepositoryImpl({
    required this.logsApi,
  });

  @override
  Future<Result<void>> createLog(
      LogEntity log,
      String token,
      ) async {
    try {

      final dto = LogDto(
        id: log.id,
        title: log.title,
        description: log.description,
        severity: log.severity,
        ipv4Address: log.ipv4Address,
        date: log.date,
        status: log.status,
      );

      await logsApi.createLog(
        token: token,
        logDto: dto,
      );

      return Success(null);

    } catch (e) {

      return Failure(
        'Error creating log',
      );
    }
  }

  @override
  Future<Result<List<LogEntity>>> getLogs(
      String token,
      ) async {
    try {

      final dtos = await logsApi.getLogs(
        token: token,
      );

      final logs = dtos
          .map((e) => e.toEntity())
          .toList();

      return Success(logs);

    } catch (e) {

      return Failure(
        'Error getting logs',
      );
    }
  }

  @override
  Future<Result<void>> updateLog(
      LogEntity log,
      String token,
      ) async {
    try {

      final dto = LogDto(
        id: log.id,
        title: log.title,
        description: log.description,
        severity: log.severity,
        ipv4Address: log.ipv4Address,
        date: log.date,
        status: log.status,
      );

      await logsApi.updateLog(
        id: log.id,
        token: token,
        logDto: dto,
      );

      return Success(null);

    } catch (e) {

      return Failure(
        'Error updating log',
      );
    }
  }

  @override
  Future<Result<void>> deleteLog(
      int id,
      String token,
      ) async {
    try {

      await logsApi.deleteLog(
        id: id,
        token: token,
      );

      return Success(null);

    } catch (e) {

      return Failure(
        'Error deleting log',
      );
    }
  }
}