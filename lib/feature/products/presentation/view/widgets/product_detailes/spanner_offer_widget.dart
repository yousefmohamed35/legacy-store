import 'package:flutter/material.dart';
import 'package:legacy_store/core/extension/context.dart';

class SpannerOfferWidget extends StatefulWidget {
  final String text;
  final double speed; // pixels per second

  const SpannerOfferWidget({
    super.key,
    required this.text,
    this.speed = 100, // 👈 سرعة الحركة
  });

  @override
  State<SpannerOfferWidget> createState() => _SpannerOfferWidgetState();
}

class _SpannerOfferWidgetState extends State<SpannerOfferWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _textWidth = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController.unbounded(vsync: this)
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation(double screenWidth, bool isRTL) {
    _controller.stop();
    _controller.value = isRTL ? -_textWidth : screenWidth;

    _controller
        .animateTo(
          isRTL ? screenWidth : -_textWidth,
          duration: Duration(
            seconds: ((screenWidth + _textWidth) / widget.speed).ceil(),
          ),
          curve: Curves.linear,
        )
        .then((_) {
          if (mounted) {
            _startAnimation(screenWidth, isRTL); // 🔁 loop
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return SizedBox(
      width: double.infinity,
      height: 40,
      child: Container(
        color: Colors.black,
        child: ClipRect(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final screenWidth = constraints.maxWidth;

              return Stack(
                children: [
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Transform.translate(
                        offset: Offset(_controller.value, 0),
                        child: MeasureSize(
                          onChange: (size) {
                            if (_textWidth != size.width) {
                              _textWidth = size.width;
                              _startAnimation(screenWidth, isRTL);
                            }
                          },
                          child: Text(
                            widget.text,
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class MeasureSize extends StatefulWidget {
  final Widget child;
  final ValueChanged<Size> onChange;

  const MeasureSize({super.key, required this.child, required this.onChange});

  @override
  State<MeasureSize> createState() => _MeasureSizeState();
}

class _MeasureSizeState extends State<MeasureSize> {
  Size? oldSize;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final size = context.size;
      if (size != null && oldSize != size) {
        oldSize = size;
        widget.onChange(size);
      }
    });

    return widget.child;
  }
}
