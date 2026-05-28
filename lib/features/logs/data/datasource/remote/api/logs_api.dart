import 'package:flutter/cupertino.dart';

import '../../../../../../core/models/dtos/message_dto.dart';
import '../../../../../../core/network/api_client.dart';
import '../models/log_dto.dart';

class LogsApi {
  final ApiClient apiClient;

  LogsApi({
    required this.apiClient,
  });

  Future<MessageDto> createLog({
    required String token,
    required LogDto logDto,
  }) async {
    final response = await apiClient.post(
      '/logs',
      headers: {
        'Authorization': 'Bearer $token',
      },
      body: logDto.toJson(),
    );

    return MessageDto.fromJson(response);
  }

  Future<List<LogDto>> getLogs({
    required String token,
  }) async {
    final response = await apiClient.get(
      '/logs',
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return (response as List)
        .map((e) => LogDto.fromJson(e))
        .toList();
  }

  Future<MessageDto> updateLog({
    required int id,
    required String token,
    required LogDto logDto,
  }) async {
    debugPrint(
      'PUT URL => /logs/${logDto.id}',
    );
    debugPrint(
      'BODY => ${logDto.toJson()}',
    );
    final response = await apiClient.put(
      '/logs/$id',
      headers: {
        'Authorization': 'Bearer $token',
      },
      body: logDto.toJson(),
    );

    debugPrint(
      'STATUS => ${response.statusCode}',
    );

    debugPrint(
      'BODY => ${response.body}',
    );
    debugPrint(
      response.statusCode.toString(),
    );
    return MessageDto.fromJson(response);
  }

  Future<MessageDto> deleteLog({
    required int id,
    required String token,
  }) async {
    final response = await apiClient.delete(
      '/logs/$id',
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return MessageDto.fromJson(response);
  }
}