import 'package:flutter/material.dart';

class DefaultAppDialog extends StatelessWidget {
  const DefaultAppDialog({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(8),
    this.radius = 8,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: padding.add(
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        ),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [child]),
        ),
      ),
    );
  }
}
