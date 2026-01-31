import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AnimatedDiscoverText extends StatelessWidget {
  const AnimatedDiscoverText({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white,
      highlightColor: Colors.black,
      child: Text(
        context.locale.discoverMore,
        style: context.textTheme.bodySmall!.copyWith(color: Colors.black45),
      ),
    );
  }
}
