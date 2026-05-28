import 'package:log_watch/features/logs/data/repositories/log_repository_impl.dart';
import 'package:log_watch/features/logs/domain/repositories/log_repository.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../core/session/session_provider.dart';

import '../../../core/network/api_client.dart';

import '../data/datasource/remote/api/logs_api.dart';

import '../domain/usecases/create_log_usecase.dart';
import '../domain/usecases/delete_log_usecase.dart';
import '../domain/usecases/get_logs_usecase.dart';
import '../domain/usecases/update_log_usecase.dart';

import '../presentation/providers/logs_provider.dart';

class LogsModule {

  static List<SingleChildWidget> providers({
    required ApiClient apiClient,
    required SessionProvider sessionProvider,
  }) {
    final logsApi = LogsApi(
      apiClient: apiClient,
    );

    final LogsRepository repository = LogsRepositoryImpl(
      logsApi: logsApi,
    );

    final getLogsUsecase = GetLogsUsecase(
      repository: repository,
    );

    final createLogUsecase = CreateLogUsecase(
      repository: repository,
    );

    final updateLogUsecase = UpdateLogUsecase(
      repository: repository,
    );

    final deleteLogUsecase = DeleteLogUsecase(
      repository: repository,
    );

    return [

      ChangeNotifierProvider(
        create: (_) => LogsProvider(
          getLogsUsecase:
          getLogsUsecase,

          createLogUsecase:
          createLogUsecase,

          updateLogUsecase:
          updateLogUsecase,

          deleteLogUsecase:
          deleteLogUsecase,

          sessionProvider:
          sessionProvider,
        ),
      ),
    ];
  }
}