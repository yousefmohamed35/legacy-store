
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppServices {
  AppServices._();

  static Future<T?> showDefaultModalSheet<T>({
    required BuildContext context,
    required bool isDismissible,
    required bool isScrollable,
    required bool hasDragBorder,
    required Widget child,
    bool expand = false,
    bool useSafeArea = false,
    Color backgroundColor = Colors.white,
  }) async =>
      showModalBottomSheet(
        context: context,
        backgroundColor: backgroundColor,
        barrierColor: Colors.black.withOpacity(0.5),
        enableDrag: isDismissible,
        isDismissible: isDismissible,
        isScrollControlled: true,
        useSafeArea: useSafeArea,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        useRootNavigator: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        builder: (context) {
          final sheetContent = Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              4.verticalSpace,
              // Drag handle bar
              if (hasDragBorder)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Container(
                    width: 110,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              if (isScrollable)
                SingleChildScrollView(
                  child: SafeArea(bottom: false, child: child),
                )
              else
                child,
            ],
          );

          return sheetContent;
        },
      );
}