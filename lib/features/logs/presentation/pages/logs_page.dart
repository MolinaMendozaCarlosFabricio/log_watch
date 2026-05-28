import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/session/session_provider.dart';

import '../providers/logs_provider.dart';

import '../widgets/empity_logs.dart';
import '../widgets/log_card.dart';
import '../widgets/log_dialog_form.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({
    super.key,
  });

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState
    extends State<LogsPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<LogsProvider>().loadLogs();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<LogsProvider>();

    final sessionProvider = context.watch<SessionProvider>();

    final state = provider.uiState;

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(

      appBar: AppBar(
        title: Center(
          child: RichText(
            text: TextSpan(
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(
                fontWeight:
                FontWeight.bold,
              ),
              children: [

                TextSpan(
                  text: 'log',
                  style: TextStyle(
                    color: colorScheme.primary,
                  ),
                ),

                TextSpan(
                  text: '-watch',
                  style: TextStyle(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),

        actions: [

          IconButton(
            onPressed: () async {
              await sessionProvider.logout();
            },

            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          showDialog(
            context: context,

            builder: (_) {
              return LogFormDialog(
                onSave: (log) {
                  provider.createLog(log);
                },
              );
            },
          );
        },

        child: const Icon(Icons.add),
      ),

      body: Builder(
        builder: (_) {
          if (state.isLoading) {
            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          if (state.logs.isEmpty) {
            return const EmptyLogs();
          }

          return ListView.separated(
            padding:
            const EdgeInsets.all(16),

            itemCount: state.logs.length,

            separatorBuilder:
                (_, __) => const SizedBox(
              height: 12,
            ),

            itemBuilder: (_, index) {
              final log = state.logs[index];
              debugPrint(
                'LOG ID PAGE => ${log.id}',
              );
              return LogCard(
                log: log,
                onEdit: () {
                  showDialog(
                    context: context,
                    builder: (_) {
                      return LogFormDialog(
                        log: log,
                        onSave: (updatedLog) {
                          provider.updateLog(updatedLog);
                        },
                      );
                    },
                  );
                },

                onDelete: () {
                  provider.deleteLog(log.id);
                },
              );
            },
          );
        },
      ),
    );
  }
}