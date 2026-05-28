import 'package:log_watch/core/results/results.dart';
import 'package:log_watch/features/logs/domain/repositories/log_repository.dart';

class DeleteLogUsecase {
  final LogsRepository repository;

  DeleteLogUsecase({
    required this.repository,
  });

  Future<Result<void>> call(
      int id,
      String token,
      ) {
    return repository.deleteLog(
      id,
      token,
    );
  }
}