import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/assets.dart';
import '../../../../../core/data/enums/enums.dart';
import '../../../../../core/services/linkes_open/linkes_opener.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import '../../../data/models/setting_model/settings.dart';

class FollowUsWidget extends StatelessWidget {
  const FollowUsWidget({super.key, required this.settings});
  final Settings settings;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryDark, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Divider()),
              10.toWidth.horizontalSpace,
              Text(
                context.locale.followUs,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontSize: 16.toFont,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryDark,
                ),
              ),
              10.toWidth.horizontalSpace,
              Expanded(child: Divider()),
            ],
          ),
          20.toHeight.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10.toWidth,
            children: [
              GestureDetector(
                onTap: () {
                  if (settings.facebookLink != '#') {
                    LinkOpener.open(
                      platform: SocialPlatform.facebook,
                      url: settings.facebookLink!,
                    );
                  }
                },
                child: SvgPicture.asset(
                  Assets.assetsSvgFacebook,
                  width: 35,
                  height: 35,
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (settings.twitterLink != '#') {
                    LinkOpener.open(
                      platform: SocialPlatform.twitter,
                      url: settings.twitterLink!,
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.blue,
                  ),
                  child: SvgPicture.asset(
                    Assets.assetsSvgTwitter,
                    width: 30,
                    height: 30,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (settings.instagramLink != '#') {
                    LinkOpener.open(
                      platform: SocialPlatform.instagram,
                      url: settings.instagramLink!,
                    );
                  }
                },
                child: SvgPicture.asset(
                  Assets.assetsSvgInstagram,
                  width: 40,
                  height: 40,
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (settings.youtubeLink != '#') {
                    LinkOpener.open(
                      platform: SocialPlatform.youtube,
                      url: settings.youtubeLink!,
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.red,
                  ),
                  child: SvgPicture.asset(
                    Assets.assetsSvgYoutube,
                    width: 30,
                    height: 30,
                  ),
                ),
              ),
            ],
          ),

          TextButton(
            onPressed: () {
              context.pushRoute(const SubscriptionViewRoute());
            },
            child: Text(
              context.locale.subscripNow,
              style: context.textTheme.bodyMedium?.copyWith(
                fontSize: 16.toFont,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryColor,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
