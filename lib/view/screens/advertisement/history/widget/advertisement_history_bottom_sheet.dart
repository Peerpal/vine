import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/advertisement_history_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/view/components/divider/custom_divider.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/switch_button/custom_switch_button.dart';

class AdvertisementHistoryBottomSheet extends StatelessWidget {
  final AdvertisementModel ads;
  const AdvertisementHistoryBottomSheet({super.key, required this.ads});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Main code
        GetBuilder<AdvertisementHistoryController>(builder: (controller) {
          return AnimatedContainer(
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
                  color: MyColor.getPrimaryColor().withValues(alpha:  0.2),
                  offset: const Offset(0, -4),
                  blurRadius: 20,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: MyStrings.manageAdvertisement.tr,
                              style: regularLarge.copyWith(color: MyColor.getSecondaryTextColor()),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                CustomDivider(height: 1, space: Dimensions.space5, color: MyColor.getBorderColor()),
                Expanded(
                  child: Container(
                    margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space10),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                            Get.toNamed(RouteHelper.addAdvertisementScreen, arguments: ads.id);
                          },
                          child: Container(
                            padding: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space15, horizontal: Dimensions.space20),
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
                                Text(MyStrings.edit.tr, style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor())),
                                const Icon(Icons.arrow_forward_ios, size: 14, color: MyColor.primaryColor),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space15, horizontal: Dimensions.space20),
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
                              Text(
                                (ads.status == AppStatus.ENABLE ? MyStrings.enabled : MyStrings.disabled).tr,
                                style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                              ),
                              CustomSwitch(
                                value: ads.status == AppStatus.ENABLE,
                                onChanged: (v) {
                                  controller.updateAdsStatus(ads.id ?? '-1');
                                },
                                activeWidget: controller.isEnableLoading ? const CircularProgressIndicator(color: MyColor.primaryColor) : const Icon(Icons.check, color: MyColor.greenSuccessColor),
                                deActiveWidget: controller.isEnableLoading ? const CircularProgressIndicator(color: MyColor.primaryColor) : const Icon(Icons.close, color: MyColor.redCancelTextColor),
                                activeColor: MyColor.greenSuccessColor,
                                deActiveColor: MyColor.colorRed,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),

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
