import 'package:animatons/data/data.dart';
import 'package:animatons/providers/providers.dart';
import 'package:animatons/utils/app_alerts.dart';
import 'package:animatons/utils/extensions.dart';
import 'package:animatons/widgets/common_container.dart';
import 'package:animatons/widgets/task_details.dart';
import 'package:animatons/widgets/task_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DisplayListOfTasks extends ConsumerWidget {
  final bool isCompletedTasks;
  final List<Task> tasks;

  const DisplayListOfTasks({
    super.key,
    this.isCompletedTasks = false,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceSize = context.deviceSize;
    final height = isCompletedTasks
        ? deviceSize.height * 0.25
        : deviceSize.height * 0.3;
    final emptyTasksAlert = isCompletedTasks
        ? 'There is no completed task yet'
        : 'There is no task to todo!';
    return CommonContainer(
      height: height,
      child: tasks.isEmpty
          ? Center(
              child: Text(
                emptyTasksAlert,
                style: context.textTheme.headlineSmall,
              ),
            )
          : ListView.separated(
              separatorBuilder: (context, index) => Divider(thickness: 1.5),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return InkWell(
                  onLongPress: () async {
                    await AppAlerts.showAlertDeleteDialog(
                      context: context,
                      ref: ref,
                      task: task,
                    );
                  },
                  onTap: () async {
                    await showModalBottomSheet(
                      context: context,
                      builder: (ctx) {
                        return TaskDetails(task: task);
                      },
                    );
                  },

                  child: TaskTile(
                    task: task,
                    onCompleted: (value) async {
                      await ref
                          .read(tasksProvider.notifier)
                          .updateTask(task)
                          .then((value) {
                            if (context.mounted) {
                              AppAlerts.displaySnackbar(
                                context,
                                task.isCompleted
                                    ? 'Task incompleted'
                                    : 'Task completed',
                              );
                            }
                          });
                    },
                  ),
                );
              },
            ),
    );
  }
}
