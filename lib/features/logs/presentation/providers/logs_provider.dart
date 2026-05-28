import 'package:flutter/material.dart';
import 'package:log_watch/core/session/session_provider.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

import '../../../../core/results/results.dart';

import '../../domain/usecases/create_log_usecase.dart';
import '../../domain/usecases/delete_log_usecase.dart';
import '../../domain/usecases/get_logs_usecase.dart';
import '../../domain/usecases/update_log_usecase.dart';

import '../states/logs_page_state.dart';

class LogsProvider extends ChangeNotifier {

  final GetLogsUsecase getLogsUsecase;
  final CreateLogUsecase createLogUsecase;
  final UpdateLogUsecase updateLogUsecase;
  final DeleteLogUsecase deleteLogUsecase;

  final SessionProvider sessionProvider;

  LogsProvider({
    required this.getLogsUsecase,
    required this.createLogUsecase,
    required this.updateLogUsecase,
    required this.deleteLogUsecase,
    required this.sessionProvider,
  });

  LogsPageState _uiState = const LogsPageState();

  LogsPageState get uiState => _uiState;

  String get _token => sessionProvider.token!;

  Future<void> loadLogs() async {
    _uiState = _uiState.copyWith(
      isLoading: true,
      error: null,
    );

    notifyListeners();

    final result = await getLogsUsecase(_token);

    switch (result) {

      case Success():
        _uiState = _uiState.copyWith(
          isLoading: false,
          logs: result.data,
        );
        break;

      case Failure():
        _uiState = _uiState.copyWith(
          isLoading: false,
          error: result.message,
        );
        break;
    }

    notifyListeners();
  }

  Future<void> createLog(
      LogEntity log,
      ) async {

    final result = await createLogUsecase(
      log,
      _token,
    );

    switch (result) {

      case Success():
        await loadLogs();
        break;

      case Failure():
        _uiState = _uiState.copyWith(
          error: result.message,
        );
        break;
    }

    notifyListeners();
  }

  Future<void> updateLog(LogEntity log) async {
    debugPrint(
      'UPDATE PROVIDER => ${log.id}',
    );
    final result = await updateLogUsecase(
      log,
      _token,
    );

    switch (result) {
      case Success():
        await loadLogs();
        break;

      case Failure():
        _uiState = _uiState.copyWith(
          error: result.message,
        );
        break;
    }

    notifyListeners();
  }

  Future<void> deleteLog(int id) async {
    final result = await deleteLogUsecase(
      id,
      _token,
    );

    switch (result) {

      case Success():
        await loadLogs();
        break;

      case Failure():
        _uiState = _uiState.copyWith(
          error: result.message,
        );
        break;
    }

    notifyListeners();
  }
}