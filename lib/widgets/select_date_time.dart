import 'package:animatons/providers/providers.dart';
import 'package:animatons/providers/time_provider.dart';
import 'package:animatons/utils/utils.dart';
import 'package:animatons/widgets/common_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';

class SelectDateTime extends ConsumerWidget {
  const SelectDateTime({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final time = ref.watch(timeProvider);
    final date = ref.watch(dateProvider);
    return Row(
      children: [
        Expanded(
          child: CommonTextField(
            title: 'Date',
            readOnly: true,
            hintText: Helpers.dateFormatter(date),
            suffixIcon: IconButton(
              onPressed: () => Helpers.selectDate(context, ref),
              icon: FaIcon(FontAwesomeIcons.calendar),
            ),
          ),
        ),

        Gap(10),
        Expanded(
          child: CommonTextField(
            title: 'Time',
            readOnly: true,
            hintText: Helpers.timeToString(time),
            suffixIcon: IconButton(
              onPressed: () => _selectTime(context, ref),
              icon: FaIcon(FontAwesomeIcons.clock),
            ),
          ),
        ),
      ],
    );
  }

  void _selectTime(BuildContext context, WidgetRef ref) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      ref.read(timeProvider.notifier).state = pickedTime;
    }
  }
}
