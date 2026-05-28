import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

class LogsPageState {
  final bool isLoading;
  final List<LogEntity> logs;
  final String? error;

  const LogsPageState({
    this.isLoading = false,
    this.logs = const [],
    this.error,
  });

  LogsPageState copyWith({
    bool? isLoading,
    List<LogEntity>? logs,
    String? error,
  }) {
    return LogsPageState(
      isLoading: isLoading ?? this.isLoading,
      logs: logs ?? this.logs,
      error: error,
    );
  }
}