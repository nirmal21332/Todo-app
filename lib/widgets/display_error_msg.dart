import 'package:animatons/utils/extensions.dart';
import 'package:animatons/widgets/common_container.dart';
import 'package:flutter/material.dart';

class DisplayErrorMessage extends StatelessWidget {
  const DisplayErrorMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceSize = context.deviceSize;
    return CommonContainer(
      width: deviceSize.width,
      height: deviceSize.height * .3,
      child: Center(child: Text('Something went wrong')),
    );
  }
}
