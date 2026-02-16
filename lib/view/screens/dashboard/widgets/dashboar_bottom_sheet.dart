import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vinance/core/helper/shared_preference_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/dashbaord/dashboard_controller.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';

class DashboardBottomSheet extends StatelessWidget {
  const DashboardBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Main code
        AnimatedContainer(
          duration: const Duration(microseconds: 700),
          curve: Curves.easeInCubic,
          margin: const EdgeInsetsDirectional.only(top: Dimensions.space20),
          decoration: BoxDecoration(
            color: MyColor.getScreenBgColor(),
            borderRadius: const BorderRadiusDirectional.only(
              topEnd: Radius.circular(25),
              topStart: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: MyColor.getPrimaryColor().withValues(alpha: 0.2),
                offset: const Offset(0, -4),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          child: const Column(
            children: [
              SizedBox(height: 40),
              // ItemBar(name: MyStrings.spotTrade, icon: MyIcons.tradeIconAction, route: RouteHelper.tradeBuySellScreen),
              // ItemBar(name: MyStrings.p2pTrade, icon: MyIcons.buySell, route: RouteHelper.p2pMainScreen),
              ItemBar(name: MyStrings.binaryTrade, icon: MyIcons.binaryTrade, route: RouteHelper.binaryChartScreen),
              SizedBox(height: 20),
            ],
          ),
        ),

        //bottom sheet closer
        Positioned(
          top: 0,
          right: 20,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(),
            child: Material(
              type: MaterialType.transparency,
              child: Ink(
                decoration: ShapeDecoration(
                  color: MyColor.getTabBarTabBackgroundColor(),
                  shape: const CircleBorder(),
                ),
                child: FittedBox(
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      Get.back();
                    },
                    icon: MyLocalImageWidget(
                      imagePath: MyIcons.doubleArrowDown,
                      imageOverlayColor: MyColor.getPrimaryTextColor(),
                      width: Dimensions.space25,
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class ItemBar extends StatelessWidget {
  final String name, icon, route;
  const ItemBar({super.key, required this.name, required this.icon, required this.route});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space15),
      child: Column(
        children: [
          GestureDetector(
            onTap: () async {
              Get.back();

              // Obtain shared preferences.
              final SharedPreferences prefs = await SharedPreferences.getInstance();
              if (prefs.getBool(SharedPreferenceHelper.rememberMeKey) ?? false) {
                Get.toNamed(route);
              } else {
                if (route == RouteHelper.tradeBuySellScreen) {
                  Get.toNamed(route);
                } else {
                  Get.toNamed(RouteHelper.authenticationScreen);
                }
              }
            },
            child: Container(
              padding:
                  const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space15, horizontal: Dimensions.space20),
              margin: const EdgeInsetsDirectional.only(bottom: Dimensions.space10),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.cardRadius2),
                border: Border.all(color: MyColor.getBorderColor()),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      MyLocalImageWidget(
                          imagePath: icon,
                          imageOverlayColor: MyColor.getPrimaryTextColor(),
                          width: Dimensions.space25,
                          height: Dimensions.space25),
                      const SizedBox(width: Dimensions.space10),
                      Text(name.tr, style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor())),
                    ],
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: MyColor.primaryColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
