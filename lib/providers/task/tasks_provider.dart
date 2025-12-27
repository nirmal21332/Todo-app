import 'package:animatons/data/repositories/task_repository_provider.dart';
import 'package:animatons/providers/task/task_notifier.dart';
import 'package:animatons/providers/task/task_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final tasksProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});
