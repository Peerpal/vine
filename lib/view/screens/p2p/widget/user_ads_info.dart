import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/p2p/p2p_my_profile_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/user/user_model.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';

import 'package:get/get.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';
import 'package:vinance/view/components/text/default_text.dart';

class UserAdsInfo extends StatelessWidget {
  final AdvertisementModel? advertisementModel;
  final P2pMyProfileController controller;
  const UserAdsInfo({super.key, required this.advertisementModel, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (controller.repo.apiClient.getUserID() == advertisementModel?.userId) {
          CustomSnackBar.error(errorList: [MyStrings.youCanTradeSelfAds]);
        } else {
          Get.toNamed(RouteHelper.p2pRequestScreen, arguments: [advertisementModel?.id, advertisementModel?.type]);
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space10),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: MyColor.getBorderColor())),
          // borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DefaultText(
                        text: MyStrings.price.tr,
                        textStyle: regularDefault.copyWith(color: MyColor.getContentTextColor()),
                      ),
                      DefaultText(
                        text: '${StringConverter.formatNumberPrecision(advertisementModel?.price ?? '', precision: 8)} ${advertisementModel?.fiat?.symbol}/${advertisementModel?.asset?.symbol}',
                        textStyle: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                      ),
                      verticalSpace(Dimensions.space10),
                      row(
                        title: MyStrings.available,
                        subtitle: '${advertisementModel?.balance} ${advertisementModel?.asset?.symbol}',
                      ),
                      verticalSpace(Dimensions.space10),
                      row(title: MyStrings.limit, subtitle: '${StringConverter.formatNumberPrecision(advertisementModel?.minimumAmount ?? '', precision: 8)} - ${StringConverter.formatNumberPrecision(advertisementModel?.maximumAmount ?? '', precision: 8)} ${advertisementModel?.fiat?.symbol}'),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(
                        advertisementModel?.paymentMethods?.length ?? 0,
                        (index) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const SizedBox(width: Dimensions.space10),
                              Text(
                                advertisementModel?.paymentMethods?[index].paymentMethod?.name ?? '',
                                style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                              ),
                              const SizedBox(width: Dimensions.space5),
                              Container(height: 10, width: 2, color: advertisementModel?.paymentMethods?[index].paymentMethod?.brandingColor == null ? MyColor.getPrimaryColor() : MyUtils.hexToColor(advertisementModel?.paymentMethods?[index].paymentMethod?.brandingColor ?? '')),
                            ],
                          );
                        },
                      ),
                    ),
                    verticalSpace(Dimensions.space30),
                    SizedBox(
                      height: Dimensions.space35,
                      width: Dimensions.space75,
                      child: RoundedButton(
                        horizontalPadding: 0,
                        verticalPadding: 0,
                        color: advertisementModel?.type == "1" ? MyColor.colorRed : MyColor.greenSuccessColor,
                        text: advertisementModel?.type == "1" ? MyStrings.sell : MyStrings.buy,
                        textStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor(), fontSize: Dimensions.fontLarge),
                        onPress: () {
                          if (controller.repo.apiClient.getUserID() == advertisementModel?.userId) {
                            CustomSnackBar.error(errorList: [MyStrings.youCanTradeSelfAds]);
                          } else {
                            Get.toNamed(RouteHelper.p2pRequestScreen, arguments: [advertisementModel?.id, advertisementModel?.type]);
                          }
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
        horizontalSpace(Dimensions.space10),
        Text(subtitle, style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor())),
      ],
    );
  }
}
