import 'dart:async';
import 'package:flutter/material.dart';

import 'default_app_dialog.dart';

class AppDialog extends StatefulWidget {
  const AppDialog({
    super.key,
    required this.img,
    required this.title,
    required this.description,
    this.successFunction,
    this.hasTimer = false,
    this.duration = 4,
    required this.children,
  });

  final String img;
  final String title;
  final String description;
  final VoidCallback? successFunction;
  final bool hasTimer;
  final int duration;
  final Widget children;

  @override
  State<AppDialog> createState() => _AppDialogState();
}

class _AppDialogState extends State<AppDialog>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultAppDialog(child: widget.children);
  }
}