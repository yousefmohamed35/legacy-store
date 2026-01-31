import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/di/injection_container.dart';
import 'package:legacy_store/feature/splash/presentation/manager/user_id_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/splash_view_body.dart';

@RoutePage()
class SplashViewPage extends StatelessWidget {
  const SplashViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<UserIdCubit>()..getTempUserId(),
      child: Scaffold(
        body: BlocBuilder<UserIdCubit, UserIdState>(
          builder: (context, state) {
            return SplashViewBody();
          },
        ),
      ),
    );
  }
}
