import 'package:animatons/data/models/task.dart';
import 'package:animatons/providers/providers.dart';
import 'package:animatons/utils/app_alerts.dart';
import 'package:animatons/utils/helpers.dart';
import 'package:animatons/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class CreateTaskScreen extends ConsumerStatefulWidget {
  static CreateTaskScreen builder(BuildContext context, GoRouterState state) =>
      const CreateTaskScreen();
  const CreateTaskScreen({super.key});

  @override
  ConsumerState<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends ConsumerState<CreateTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Task')),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CommonTextField(
              title: 'Task Title',
              hintText: 'Task Title',
              controller: _titleController,
            ),
            const Gap(20),
            const CategoriesSelection(),
            const Gap(20),
            const SelectDateTime(),
            const Gap(20),
            CommonTextField(
              title: 'Note',
              hintText: 'Task Note',
              maxLines: 6,
              controller: _noteController,
            ),
            const Gap(20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              onPressed: _createTask,
              child: const DisplayWhiteText(text: 'Save', color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  void _createTask() async {
    final title = _titleController.text.trim();
    final note = _noteController.text.trim();
    final date = ref.read(dateProvider);
    final time = ref.read(timeProvider);
    final category = ref.read(categoryProvider);

    if (title.isNotEmpty) {
      final task = Task(
        title: title,
        note: note,
        date: Helpers.dateFormatter(date),
        time: Helpers.timeToString(time),
        category: category,
        isCompleted: false,
      );

      await ref.read(tasksProvider.notifier).createTask(task).then((value) {
        if (context.mounted) {
          AppAlerts.displaySnackbar(context, 'Task created successfully');
          context.pop();
        }
      });
    } else {
      AppAlerts.displaySnackbar(context, 'Title cannot be empty');
    }
  }
}
