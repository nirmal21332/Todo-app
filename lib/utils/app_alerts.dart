import 'package:animatons/data/models/task.dart';
import 'package:animatons/providers/task/tasks_provider.dart';
import 'package:animatons/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AppAlerts {
  const AppAlerts._();

  static displaySnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: context.textTheme.bodyMedium),
        backgroundColor: context.colorScheme.onSecondary,
      ),
    );
  }

  static Future<void> showAlertDeleteDialog({
    required BuildContext context,
    required WidgetRef ref,
    required Task task,
  }) async {
    Widget cancelButton = TextButton(
      onPressed: () {
        context.pop();
      },
      child: Text('No'),
    );

    Widget deleteButton = TextButton(
      onPressed: () async {
        await ref.read(tasksProvider.notifier).deleteTask(task).then((value) {
          if (context.mounted) {
            displaySnackbar(context, 'Task deleted successfully');
          }
        });
        if (context.mounted) {
          context.pop();
        }
      },
      child: Text('Yes'),
    );
    AlertDialog alert = AlertDialog(
      title: Text('Are you sure you want to delete this task?'),
      actions: [deleteButton, cancelButton],
    );
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
