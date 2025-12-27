// ignore_for_file: unused_local_variable

import 'package:animatons/data/models/task.dart';
import 'package:animatons/data/repositories/task_repository.dart';
import 'package:animatons/providers/task/task_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

class TaskNotifier extends StateNotifier<TaskState> {
  final TaskRepository _repository;

  TaskNotifier(this._repository) : super(TaskState(tasks: [])) {
    getTasks();
  }

  Future<void> createTask(Task task) async {
    try {
      debugPrint('Creating task: ${task.title}');
      await _repository.addTask(task);
      getTasks();
    } catch (e) {
      debugPrint('Error creating task: $e');
    }
  }

  Future<void> deleteTask(Task task) async {
    try {
      debugPrint('Deleting task: ${task.id}');
      await _repository.deleteTask(task);
      getTasks();
    } catch (e) {
      debugPrint('Error deleting task: $e');
    }
  }

  Future<void> updateTask(Task task) async {
    try {
      debugPrint('Updating task: ${task.id}');
      final isCompleted = !task.isCompleted;
      final updatedTask = task.copyWith(isCompleted: isCompleted);
      await _repository.updateTask(updatedTask);
      getTasks();
    } catch (e) {
      debugPrint('Error updating task: $e');
    }
  }

  void getTasks() async {
    try {
      final tasks = await _repository.getAllTasks();
      debugPrint('Fetched ${tasks.length} tasks from repository');
      state = state.copyWith(tasks: tasks);
    } catch (e) {
      debugPrint('Error fetching tasks: $e');
    }
  }
}
