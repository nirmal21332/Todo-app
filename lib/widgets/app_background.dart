import 'package:animatons/utils/extensions.dart';
import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget? body;
  final Widget? header;
  final double? headerHeight;

  const AppBackground({super.key, this.body, this.header, this.headerHeight});

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final deviceSize = MediaQuery.of(context).size;

    return Column(
      children: [
        Container(
          height: headerHeight,
          width: deviceSize.width,
          color: colors.primary,
          child: Center(child: header),
        ),
        Expanded(
          child: Container(
            width: deviceSize.width,
            color: colors.background,
            child: body,
          ),
        ),
      ],
    );
  }
}
