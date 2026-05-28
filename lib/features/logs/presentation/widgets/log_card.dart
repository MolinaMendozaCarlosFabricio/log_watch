import 'package:flutter/material.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

class LogCard extends StatelessWidget {

  final LogEntity log;

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const LogCard({
    super.key,
    required this.log,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  log.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                Chip(
                  label: Text(
                    'Severity ${log.severity}',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(log.description),

            const SizedBox(height: 12),

            Text(
              'IP: ${log.ipv4Address}',
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [

                IconButton(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit),
                ),

                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}