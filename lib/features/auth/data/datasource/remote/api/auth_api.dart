import 'package:log_watch/core/models/dtos/message_dto.dart';
import 'package:log_watch/core/network/api_client.dart';
import 'package:log_watch/features/auth/data/datasource/remote/models/token_dto.dart';
import 'package:log_watch/features/auth/data/datasource/remote/models/user_dto.dart';

class AuthApi {
  final ApiClient apiClient;

  AuthApi({
    required this.apiClient,
  });

  Future<MessageDto> register({
    required String email,
    required String password,
  }) async {
    final newUser = UserDto(id: 0, email: email, password: password);
    final response = await apiClient.post(
      '/auth/register',
      body: newUser.toJson(),
    );

    return MessageDto.fromJson(response);
  }

  Future<TokenDto> login({
    required String email,
    required String password,
  }) async {
    final user = UserDto(id: 0, email: email, password: password);
    final response = await apiClient.post(
      '/auth/login',
      body: user.toJson(),
    );

    return TokenDto.fromJson(response);
  }
}