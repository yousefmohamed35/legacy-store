import 'package:cached_network_image/cached_network_image.dart';
import 'package:legacy_store/core/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:shimmer/shimmer.dart';

import '../../data/enums/enums.dart';

class AppCachedNetworkImage extends StatelessWidget {
  const AppCachedNetworkImage({
    super.key,
    this.isSmall = false,
    required this.imageUrl,
    this.type = ImageType.jpg,
    this.width,
    this.height,
    this.fit,
  });

  final bool isSmall;
  final String imageUrl;
  final ImageType type;
  final double? width;
  final double? height;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case ImageType.png:
      case ImageType.jpg:
      case ImageType.jpeg:
        return isSmall
            ? CircleAvatar(
                backgroundColor: AppColors.primaryLight,
                radius: width,
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: width,
                    height: height,
                    fit: fit,
                    placeholder: (_, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: double.infinity,
                        color: Colors.grey[300],
                      ),
                    ),
                    errorWidget: (_, __, error) => Container(
                      color: Colors.grey[200],
                      child: SvgPicture.asset(Assets.assetsSvgEmptyImage),
                    ),
                  ),
                ),
              )
            : CachedNetworkImage(
                imageUrl: imageUrl,
                width: width,
                height: height,
                fit: fit,
                placeholder: (_, url) => Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: double.infinity,
                    color: Colors.grey[300],
                  ),
                ),
                errorWidget: (_, __, error) => Container(
                  color: Colors.grey[200],
                  child: SvgPicture.asset(Assets.assetsSvgEmptyImage),
                ),
              );
      case ImageType.svg:
        return SvgPicture.network(
          imageUrl,
          height: height,
          width: width,
          fit: fit ?? BoxFit.contain,
        );
    }
  }
}
