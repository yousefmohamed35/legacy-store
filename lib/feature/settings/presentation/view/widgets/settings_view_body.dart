import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/presentation/widgets/language/language_bottom_sheet.dart';
import '../../../../../core/services/core_utils/app_services.dart';
import '../../../data/models/setting_model/settings.dart';
import 'about_store_widget.dart';
import 'contact_info_widget.dart';
import 'follow_us_widget.dart';
import 'setting_header_widget.dart';
import 'setting_label_info.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key, required this.settings});
  final Settings settings;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SettingHeaderWidget(name: settings.name!, url: settings.siteName!, logo: settings.logo??'',),
          30.toHeight.verticalSpace,
          SettingLabelInfo(
            title: context.locale.language,
            icon: PhosphorIcons.translate,
            onTap: () {
              AppServices.showDefaultModalSheet(
                context: context,
                isDismissible: true,
                isScrollable: false,
                child: const LanguageBottomSheet(),
              );
            },
            isTrialing: true,
          ),
          20.toHeight.verticalSpace,
          AboutStoreWidget(description: settings.contactAddress!),
          20.toHeight.verticalSpace,
          ContactInfoWidget(
            address: settings.contactAddress!,
            phone: settings.contactPhone!,
            email: settings.contactEmail!,
          ),
          20.toHeight.verticalSpace,
          FollowUsWidget(settings: settings,),
          10.toHeight.verticalSpace,
          Text(settings.copyright!, style: context.textTheme.labelSmall),
        ],
      ),
    );
  }
}
