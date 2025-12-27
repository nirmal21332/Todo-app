import 'package:flutter/material.dart';

class CircleContainer extends StatelessWidget {
  const CircleContainer({
    super.key,
    this.child,
    this.color,
    this.borderWidth,
    this.borderColor,
  });

  final Widget? child;
  final Color? color;
  final double? borderWidth;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(
          width: borderWidth ?? 2,
          color: borderColor ?? Colors.transparent,
        ),
      ),
      child: Center(child: child),
    );
  }
}
