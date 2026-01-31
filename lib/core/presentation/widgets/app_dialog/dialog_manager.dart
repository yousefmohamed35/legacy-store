import 'package:flutter/material.dart';
import 'default_app_dialog.dart';

class DialogManager {
  static Future<T?> showAppDialog<T>(
      {required BuildContext context, required Widget child}) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => DefaultAppDialog(
        child: child,
      ),
    );
  }
}