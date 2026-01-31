import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';

import '../../../../../core/utilities/theme/app_colors.dart';
import 'custom_setting_tile.dart';

class ContactInfoWidget extends StatelessWidget {
  const ContactInfoWidget({
    super.key,
    required this.address,
    required this.phone,
    required this.email,
  });
  final String address;
  final String phone;
  final String email;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          CustomSettingTile(
            title: context.locale.contactInfo,
            icon: PhosphorIcons.map_pin,
          ),
          Divider(),
          CustomSettingTile(
            title: context.locale.address,
            icon: PhosphorIcons.address_book,
            subTitle: address,
          ),
          Divider(),
          CustomSettingTile(
            title: context.locale.phone,
            icon: PhosphorIcons.phone,
            subTitle: phone,
          ),
          Divider(),
          CustomSettingTile(
            title: context.locale.email,
            icon: PhosphorIcons.envelope,
            subTitle: email,
          ),
          Divider(),
          TextButton(
            onPressed: () {
              context.pushRoute(const ContactUsViewRoute());
            },
            child: Text(
              context.locale.contactUs,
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
