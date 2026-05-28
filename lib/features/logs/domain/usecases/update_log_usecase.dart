import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';
import 'package:log_watch/features/logs/domain/repositories/log_repository.dart';

class UpdateLogUsecase {
  final LogsRepository repository;

  UpdateLogUsecase({
    required this.repository,
  });

  Future<Result<void>> call(
      LogEntity log,
      String token,
      ) {
    return repository.updateLog(
      log,
      token,
    );
  }
}