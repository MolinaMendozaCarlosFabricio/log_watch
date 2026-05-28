import 'package:log_watch/core/navigation/navigation_service.dart';
import 'package:log_watch/core/network/api_client.dart';
import 'package:log_watch/core/session/session_provider.dart';
import 'package:log_watch/features/auth/data/datasource/remote/api/auth_api.dart';
import 'package:log_watch/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:log_watch/features/auth/domain/repositories/auth_repository.dart';
import 'package:log_watch/features/auth/domain/usecases/login_usecase.dart';
import 'package:log_watch/features/auth/domain/usecases/register_usecase.dart';
import 'package:log_watch/features/auth/presentation/providers/login_provider.dart';
import 'package:log_watch/features/auth/presentation/providers/register_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AuthModule {
  static List<SingleChildWidget> providers({
    required ApiClient apiClient,
    required NavigationService navigationService,
    required SessionProvider sessionProvider,
  }) {
    final authApi = AuthApi(
      apiClient: apiClient,
    );

    final AuthRepository repository = AuthRepositoryImpl(
      authApi: authApi,
    );

    final loginUsecase = LoginUsecase(
      repository: repository,
    );

    final registerUsecase = RegisterUsecase(
      repository: repository,
    );

    return [
      ChangeNotifierProvider(
        create: (_) => LoginProvider(
          loginUsecase: loginUsecase,
          navigationService: navigationService,
          sessionProvider: sessionProvider
        ),
      ),
      ChangeNotifierProvider(
        create: (_) => RegisterProvider(
          registerUsecase: registerUsecase,
          navigationService: navigationService,
        ),
      ),
    ];
  }
}