import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

class LogDto {
  final int id;
  final String title;
  final String description;
  final int severity;
  final String ipv4Address;
  final DateTime date;
  final int status;

  LogDto({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.ipv4Address,
    required this.date,
    required this.status,
  });

  LogDto.fromJson(Map<String, dynamic> json,)
    :
      id = json['id'],
      title = json['title'],
      description = json['description'],
      severity = json['severity'],
      ipv4Address = json['ipv4_address'],
      date = DateTime.parse(json['date']),
      status = json['status'];

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'severity': severity,
      'ipv4_address': ipv4Address,
      'status': status,
    };
  }

  LogEntity toEntity() {
    return LogEntity(
      id: id,
      title: title,
      description: description,
      severity: severity,
      ipv4Address: ipv4Address,
      date: date,
      status: status,
    );
  }
}