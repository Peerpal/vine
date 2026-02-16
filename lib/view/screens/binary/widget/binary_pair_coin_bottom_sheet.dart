import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/binary/binary_chart_controller.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/image/my_network_image_widget.dart';

class BinaryPairCoinBottomSheet extends StatelessWidget {
  const BinaryPairCoinBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Main code
        GetBuilder<BinaryTradeController>(
          builder: (controller) {
            return AnimatedContainer(width: double.infinity,
              duration: const Duration(microseconds: 700),
              curve: Curves.easeInCubic,
              margin: const EdgeInsetsDirectional.only(top: Dimensions.space20),
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space10),
              decoration: BoxDecoration(
                color: MyColor.getScreenBgColor(),
                borderRadius: const BorderRadiusDirectional.only(topEnd: Radius.circular(25), topStart: Radius.circular(25)),
                boxShadow: [
                  BoxShadow(color: MyColor.getPrimaryColor().withValues(alpha:  0.2), offset: const Offset(0, -4), blurRadius: 20, spreadRadius: 0),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: Dimensions.space50),
                  Text(MyStrings.maxTradingCoins.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                  const SizedBox(height: Dimensions.space10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(controller.maxTradeCoinPair.length, (index) {
                        return InkWell(
                          onTap: () {
                            controller.changeActiveCoin(controller.maxTradeCoinPair[index]);
                            Get.back();
                          },
                          child: Container(
                            decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.space10)),
                            padding: const EdgeInsets.all(Dimensions.space10),
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsetsDirectional.only(start: Dimensions.space25),
                                      child: Container(
                                        decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                        child: MyNetworkImageWidget(
                                          imageUrl: controller.maxTradeCoinPair[index].market?.currency?.imageUrl ?? '',
                                          width: Dimensions.space40,
                                          height: Dimensions.space40,
                                          radius: Dimensions.radiusMax,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                      child: MyNetworkImageWidget(
                                        imageUrl: controller.maxTradeCoinPair[index].coin?.imageUrl ?? '',
                                        width: Dimensions.space40,
                                        height: Dimensions.space40,
                                        radius: Dimensions.radiusMax,
                                      ),
                                    ),
                                  ],
                                ),
                                horizontalSpace(Dimensions.space10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${controller.maxTradeCoinPair[index].coin?.symbol ?? ''}/${controller.maxTradeCoinPair[index].market?.currency?.symbol ?? ''}",
                                      style: semiBoldLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                                    ),
                                    Text(
                                      controller.maxTradeCoinPair[index].market?.currency?.symbol ?? '',
                                      style: regularSmall.copyWith(color: MyColor.getPrimaryTextColor()),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: Dimensions.space20),
                  Text(MyStrings.minTradingCoins.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                  const SizedBox(height: Dimensions.space10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(controller.minTradeCoinPair.length, (index) {
                        return InkWell(
                          onTap: () {
                            controller.changeActiveCoin(controller.minTradeCoinPair[index]);
                            Get.back();
                          },
                          child: Container(
                            decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.space10)),
                            padding: const EdgeInsets.all(Dimensions.space10),
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsetsDirectional.only(start: Dimensions.space25),
                                      child: Container(
                                        decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                        child: MyNetworkImageWidget(
                                          imageUrl: controller.activeCoin.market?.currency?.imageUrl ?? '',
                                          width: Dimensions.space40,
                                          height: Dimensions.space40,
                                          radius: Dimensions.radiusMax,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                      child: MyNetworkImageWidget(
                                        imageUrl: controller.activeCoin.coin?.imageUrl ?? '',
                                        width: Dimensions.space40,
                                        height: Dimensions.space40,
                                        radius: Dimensions.radiusMax,
                                      ),
                                    ),
                                  ],
                                ),
                                horizontalSpace(Dimensions.space10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${controller.activeCoin.coin?.symbol ?? ''}/${controller.activeCoin.market?.currency?.symbol ?? ''}",
                                      style: semiBoldLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                                    ),
                                    Text(
                                      controller.activeCoin.market?.currency?.symbol ?? '',
                                      style: regularSmall.copyWith(color: MyColor.getPrimaryTextColor()),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: Dimensions.space50),
                ],
              ),
            );
          },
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
