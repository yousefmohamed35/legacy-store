import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/presentation/widgets/error_screen.dart';
import 'package:legacy_store/di/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utilities/theme/app_colors.dart';
import '../manager/setting_cubit.dart';
import 'widgets/settings_view_body.dart';

@RoutePage()
class SettingsViewPage extends StatelessWidget {
  const SettingsViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<SettingCubit>()..fetchSettings(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.locale.settings),
          backgroundColor: AppColors.secondaryLight,
        ),
        body: BlocBuilder<SettingCubit, SettingState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              loaded: (settingModel) =>
                  SettingsViewBody(settings: settingModel.data!.settings!),
              error: (message) => ErrorScreen(message: message),
            );
          },
        ),
      ),
    );
  }
}
