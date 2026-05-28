import 'package:flutter/material.dart';
import 'package:log_watch/features/logs/domain/entities/log_entity.dart';

class LogFormDialog extends StatefulWidget {

  final LogEntity? log;

  final Function(LogEntity log) onSave;

  const LogFormDialog({
    super.key,
    this.log,
    required this.onSave,
  });

  @override
  State<LogFormDialog> createState() => _LogFormDialogState();
}

class _LogFormDialogState
    extends State<LogFormDialog> {

  late final TextEditingController titleController;

  late final TextEditingController descriptionController;

  late final TextEditingController ipController;

  int severity = 1;

  @override
  void initState() {
    super.initState();

    final log = widget.log;

    titleController = TextEditingController(
          text: log?.title,
        );

    descriptionController = TextEditingController(
          text: log?.description,
        );

    ipController = TextEditingController(
          text: log?.ipv4Address,
        );

    severity = log?.severity ?? 1;
  }

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      title: Text(
        widget.log == null ? 'Crear log' : 'Editar log',
      ),

      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            TextField(
              controller: titleController,

              decoration: const InputDecoration(
                labelText: 'Título',
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: descriptionController,

              decoration: const InputDecoration(
                labelText: 'Descripción',
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: ipController,

              decoration: const InputDecoration(
                labelText: 'IPv4',
              ),
            ),

            const SizedBox(height: 12),

            DropdownButton<int>(
              value: severity,

              items: [1, 2, 3, 4, 5].map((e) => DropdownMenuItem(
                      value: e,
                      child:
                      Text('$e'),
                    ),
              ).toList(),

              onChanged: (value) {
                setState(() {
                  severity = value!;
                });
              },
            ),
          ],
        ),
      ),

      actions: [

        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },

          child: const Text('Cancelar'),
        ),

        FilledButton(
          onPressed: () {
            debugPrint(
              'LOG ID DIALOG => ${widget.log?.id}',
            );

            widget.onSave(
              LogEntity(
                id: widget.log?.id ?? 0,
                title: titleController.text,
                description: descriptionController.text,
                severity: severity,
                ipv4Address: ipController.text,
                date: DateTime.now(),
                status: 1,
              ),
            );

            Navigator.pop(context);
          },

          child: const Text(
            'Guardar',
          ),
        ),
      ],
    );
  }
}