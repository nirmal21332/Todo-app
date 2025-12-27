import 'package:animatons/utils/task_category.dart';
import 'package:flutter_riverpod/legacy.dart';

final categoryProvider = StateProvider.autoDispose<TaskCategory>((ref) {
  return TaskCategory.others;
});
