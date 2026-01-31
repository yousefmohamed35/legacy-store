import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';
import '../../utilities/theme/app_colors.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.tabsRouter,
  });
  final int selectedIndex;
  final TabsRouter tabsRouter;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
      child: SafeArea(
        child: Container(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.secondaryLight,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(.1)),
            ],
          ),
          child: GNav(
            rippleColor:
                Colors.transparent, // tab button ripple color when pressed

            haptic: true, // haptic feedback
            tabBorderRadius: 15,

            curve: Curves.easeIn, // tab animation curves
            duration: const Duration(
              milliseconds: 300,
            ), // tab animation duration
            gap: 10, // the tab button gap between icon and text
            color: Colors.grey[800], // unselected icon color
            activeColor: Theme.of(
              context,
            ).primaryColor, // selected icon and text color
            iconSize: 28, // tab button icon size
            tabBackgroundColor: Colors.black.withOpacity(
              0.15,
            ), // selected tab background color
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ), // navigation bar padding
            // backgroundColor: Colors.white,
            selectedIndex: selectedIndex,
            onTabChange: tabsRouter.setActiveIndex,
            tabs: [
              GButton(
                icon: selectedIndex == 0
                    ? PhosphorIcons.house_fill
                    : PhosphorIcons.house,
                text: context.locale.home,
                iconColor: context.primaryColor,
                borderRadius: BorderRadius.circular(60),
              ),
              GButton(
                icon: selectedIndex == 1
                    ? Icons.grid_view_rounded
                    : Icons.grid_view,
                text: context.locale.categories,
                iconColor: context.primaryColor,
                borderRadius: BorderRadius.circular(60),
              ),

              // GButton(
              //   icon: selectedIndex == 2
              //       ? PhosphorIcons.shopping_bag_fill
              //       : PhosphorIcons.shopping_bag,
              //   text: context.locale.cart,
              //   iconColor: context.primaryColor,
              //   borderRadius: BorderRadius.circular(60),
              // ),
              GButton(
                icon: selectedIndex == 2
                    ? PhosphorIcons.user_circle_fill
                    : PhosphorIcons.user_circle,
                text: context.locale.settings,
                iconColor: context.primaryColor,
                borderRadius: BorderRadius.circular(60),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
