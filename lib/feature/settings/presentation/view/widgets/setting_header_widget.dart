import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/app_cached_network_image.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/services/linkes_open/linkes_opener.dart';
import '../../../../../core/utilities/theme/app_colors.dart';

class SettingHeaderWidget extends StatelessWidget {
  const SettingHeaderWidget({
    super.key,
    required this.name,
    required this.url,
    required this.logo,
  });
  final String name;
  final String url;
  final String logo;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.toHeight,
      width: double.infinity,
      color: AppColors.secondaryLight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppCachedNetworkImage(
            imageUrl: logo,
            isSmall: true,
            width: 20,
            height: 20,
          ),
          10.toHeight.verticalSpace,
          Text(
            name,
            style: context.textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: 18.toFont,
            ),
          ),
          GestureDetector(
            onTap: () {
              LinkOpener.open(
                platform: SocialPlatform.website,
                url: 'https://$url',
              );
            },
            child: Text(
              url,
              style: context.textTheme.labelSmall?.copyWith(
                color: Colors.white70,
                fontSize: 16.toFont,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
