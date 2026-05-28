import 'package:flutter/material.dart';

class EmptyLogs extends StatelessWidget {
  const EmptyLogs({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            Icons.security,
            size: 72,
            color: Theme.of(context).colorScheme.primary,
          ),

          const SizedBox(height: 16),

          Text(
            'No hay logs',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}