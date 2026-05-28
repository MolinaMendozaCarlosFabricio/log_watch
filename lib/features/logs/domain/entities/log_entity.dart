class LogEntity {
  final int id;
  final String title;
  final String description;
  final int severity;
  final String ipv4Address;
  final DateTime date;
  final int status;

  LogEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.ipv4Address,
    required this.date,
    required this.status,
  });
}