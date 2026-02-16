import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/all_advertisement_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_data.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/country_model/country_model.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/divider/custom_divider.dart';
import 'package:vinance/view/components/dropdown/generic_drop_down.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/text-form-field/custom_widget_text_field.dart';

class AllAdsFilterBottomSheet extends StatelessWidget {
  const AllAdsFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Main code
        GetBuilder<AllAdvertisementController>(builder: (controller) {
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
                              text: MyStrings.manageP2PAdvertisement.tr,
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
                        const SizedBox(height: Dimensions.space20),
                        CustomWidgetTextField(
                          controller: controller.amountController,
                          hintText:  MyStrings.enterAmount,
                          onChanged: (v) {},
                          labelText: MyStrings.amount,
                          inputTextAlign: TextAlign.start,
                          padding: EdgeInsets.zero,
                          readOnly: false,
                        ),
                        const SizedBox(height: Dimensions.space20),
                        GenericDropdown<CoinModel>(
                          displayItem: (t) => t.symbol ?? '',
                          list: controller.coins,
                          selectedValue: controller.selectedCoin,
                          bgColor: MyColor.getScreenBgSecondaryColor(),
                          title: MyStrings.selectCoin,
                          titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                          onChanged: (value) {
                            print(value?.toJson());
                            if (value != null) {
                              controller.selectCoin(value);
                            }
                          },
                        ),
                        const SizedBox(height: Dimensions.space20),
                        GenericDropdown<CoinModel>(
                          displayItem: (t) => t.symbol ?? '',
                          list: controller.currencies,
                          selectedValue: controller.selectedCurrency,
                          bgColor: MyColor.getScreenBgSecondaryColor(),
                          title: MyStrings.selectCurrency,
                          titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectCoin(value, isCurrency: true);
                            }
                          },
                        ),
                        const SizedBox(height: Dimensions.space20),
                        GenericDropdown<PaymentMethodPaymentMethod>(
                          displayItem: (t) => t.name ?? '',
                          list: controller.paymentMethod.where((v) => v.supportedCurrency?.contains(controller.selectedCurrency?.symbol) ?? true).toList(),
                          selectedValue: controller.selectedPaymentMethod,
                          bgColor: MyColor.getScreenBgSecondaryColor(),
                          title: MyStrings.selectPaymentMethod,
                          titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectPaymentMethod(value);
                            }
                          },
                        ),
                        const SizedBox(height: Dimensions.space20),
                        GenericDropdown<Countries>(
                          displayItem: (t) => t.country ?? '',
                          list: controller.countries,
                          selectedValue: controller.selectedCountry,
                          bgColor: MyColor.getScreenBgSecondaryColor(),
                          title: MyStrings.selectACountry,
                          titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                          onChanged: (value) {
                            if (value != null) {
                              controller.selectCountry(value);
                            }
                          },
                        ),
                        const SizedBox(height: Dimensions.space20),
                        Row(
                          children: [
                            Expanded(
                                child: RoundedButton(
                              color: MyColor.getScreenBgSecondaryColor(),
                              text: MyStrings.reset.tr,
                              onPress: () {
                                controller.clearFilter();
                                controller.filterAdsData();
                              },
                            )),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                                child: RoundedButton(
                              text: MyStrings.filter,
                              onPress: () {
                                Get.back();
                                controller.filterAdsData();
                              },
                            ))
                          ],
                        )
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
