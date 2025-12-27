// ignore_for_file: override_on_non_overriding_member

import 'package:animatons/data/models/task.dart';
import 'package:equatable/equatable.dart';

class TaskState extends Equatable {
  final List<Task> tasks;

  const TaskState({required this.tasks});

  const TaskState.initial({this.tasks = const []});

  TaskState copyWith({List<Task>? tasks}) {
    return TaskState(tasks: tasks ?? this.tasks);
  }

  @override
  List<Object?> get props => [tasks];
}
