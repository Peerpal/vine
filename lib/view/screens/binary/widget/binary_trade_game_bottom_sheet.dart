import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/binary/binary_chart_controller.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';
import 'package:vinance/view/components/text/label_text.dart';

class BinaryGameBottomSheet extends StatelessWidget {
  const BinaryGameBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        //Main code
        GetBuilder<BinaryTradeController>(builder: (controller) {
          return AnimatedContainer(
            duration: const Duration(microseconds: 700),
            curve: Curves.easeInCubic,
            margin: const EdgeInsetsDirectional.only(top: Dimensions.space20),
            decoration: BoxDecoration(
              color: MyColor.getScreenBgColor(),
              borderRadius:
                  const BorderRadiusDirectional.only(topEnd: Radius.circular(25), topStart: Radius.circular(25)),
              boxShadow: [
                BoxShadow(
                  color: MyColor.getPrimaryColor().withValues(alpha: 0.2),
                  offset: const Offset(0, -4),
                  blurRadius: 20,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: Dimensions.space25),
                  const SizedBox(height: Dimensions.space25),
                  LabelText(text: "${MyStrings.amount.tr} (${controller.activeCoin.symbol})"),
                  const SizedBox(height: Dimensions.space10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          double amount = double.tryParse(controller.amountController.text) ?? 0.0;
                          if (amount > 0.0) {
                            controller.amountController.text = (amount - 1).toString();
                            controller.calculateFixedAmount(amount - 1);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: MyColor.getPrimaryColor(), width: .5),
                            borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                            color: MyColor.getFilterTapActionButtonBgColorActive(),
                          ),
                          child: Text(
                            '-',
                            style: boldDefault.copyWith(color: MyColor.getLabelTextColor(), fontSize: 28),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                            if (value.isNotEmpty) {
                              double amount = double.tryParse(value) ?? 0.0;
                              controller.calculateFixedAmount(amount);
                            }
                          },
                          controller: controller.amountController,
                          textAlign: TextAlign.center,
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$'))],
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: "0.0",
                            fillColor: MyColor.transparentColor,
                            border: InputBorder.none,
                            constraints: BoxConstraints(maxWidth: context.width / 2),
                          ),
                          style: boldDefault.copyWith(fontSize: 28, color: MyColor.getLabelTextColor()),
                        ),
                      ),
                      // const SizedBox(width: Dimensions.space20),
                      InkWell(
                        onTap: () {
                          double amount = double.tryParse(controller.amountController.text) ?? 0.0;
                          controller.amountController.text = (amount + 1).toString();
                          controller.calculateFixedAmount(amount + 1);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                              border: Border.all(color: MyColor.getPrimaryColor(), width: .5),
                              borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                              color: MyColor.getFilterTapActionButtonBgColorActive()),
                          child: Text(
                            '+',
                            style: boldDefault.copyWith(color: MyColor.getLabelTextColor(), fontSize: 28),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Dimensions.space40),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        Expanded(
                          child: PopupMenuButton(
                            color: MyColor.getScreenBgColor(),
                            position: PopupMenuPosition.under,
                            offset: const Offset(80, -30),
                            onSelected: (value) {
                              if (controller.selectedTradeDuration.toLowerCase() !=
                                  controller.tradeDuration[value].toLowerCase()) {
                                controller.selectDuration(controller.tradeDuration[value]);
                              }
                            },
                            itemBuilder: (context) {
                              return List.generate(
                                controller.tradeDuration.length,
                                (index) => PopupMenuItem(
                                  value: index,
                                  child: menuPopItem(
                                      text: StringConverter.convertSecondToMinute(controller.tradeDuration[index]),
                                      isSelected: controller.tradeDuration[index] == controller.selectedTradeDuration),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: MyColor.getPrimaryColor(), width: .5),
                                borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                                color: MyColor.getFilterTapActionButtonBgColorActive(),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const LabelText(text: MyStrings.duration),
                                  Row(
                                    children: [
                                      const Icon(Icons.watch_later_outlined),
                                      const SizedBox(width: 5),
                                      Text(StringConverter.convertSecondToMinute(controller.selectedTradeDuration),
                                          style:
                                              boldDefault.copyWith(color: MyColor.getLabelTextColor(), fontSize: 28)),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: Dimensions.space20),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: MyColor.getPrimaryColor(), width: .5),
                              borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                              color: MyColor.getFilterTapActionButtonBgColorActive(),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const LabelText(text: MyStrings.profit),
                                Text(
                                    "+${StringConverter.formatNumber(controller.activeCoin.binaryTradeProfit.toString(), precision: 0)}%",
                                    style: boldDefault.copyWith(color: MyColor.greenSuccessColor, fontSize: 28)),
                                Text("+${controller.getAmount}",
                                    style: lightDefault.copyWith(color: MyColor.greenSuccessColor)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Dimensions.space20),
                  FittedBox(
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => controller.changeDirection("higher"),
                          child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: controller.direction == "higher"
                                        ? MyColor.greenSuccessColor
                                        : MyColor.getFilterTapActionButtonBgColorActive(),
                                    width: .5),
                                borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                                color: controller.direction == "higher"
                                    ? MyColor.greenSuccessColor
                                    : MyColor.getFilterTapActionButtonBgColorActive(),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.arrow_upward, color: MyColor.colorWhite),
                                  const SizedBox(width: 5),
                                  Text(
                                    MyStrings.higher.tr,
                                    style: boldDefault.copyWith(color: MyColor.getLabelTextColor(), fontSize: 28),
                                  ),
                                ],
                              )),
                        ),
                        const SizedBox(width: Dimensions.space20),
                        InkWell(
                          onTap: () => controller.changeDirection("lower"),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: controller.direction == "lower"
                                        ? MyColor.redCancelTextColor
                                        : MyColor.getFilterTapActionButtonBgColorActive(),
                                    width: .5),
                                borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
                                color: controller.direction == "lower"
                                    ? MyColor.redCancelTextColor
                                    : MyColor.getFilterTapActionButtonBgColorActive()),
                            child: Row(
                              children: [
                                const Icon(Icons.arrow_downward, color: MyColor.colorWhite),
                                const SizedBox(width: 5),
                                Text(
                                  MyStrings.lower.tr,
                                  style: boldDefault.copyWith(color: MyColor.getLabelTextColor(), fontSize: 28),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Dimensions.space30),
                  RoundedButton(
                      text: MyStrings.startTrade,
                      onPress: () {
                        double amount = double.tryParse(controller.amountController.text) ?? 0;
                        double minAmount = double.tryParse(controller.activeCoin.minBinaryTradeAmount ?? "0") ?? 0;
                        double maxAmount = double.tryParse(controller.activeCoin.maxBinaryTradeAmount ?? "0") ?? 0;
                        printx(amount);
                        printx(minAmount);
                        printx(maxAmount);
                        printx(amount <= maxAmount && amount >= minAmount);
                        if (amount <= maxAmount && amount >= minAmount) {
                          controller.orderTrade();
                        } else {
                          CustomSnackBar.error(errorList: [
                            "${MyStrings.investAmountMustBeBetween.tr} $minAmount ${MyStrings.to.tr} $maxAmount"
                          ]);
                        }
                      },
                      isLoading: controller.isSubmitLoading),
                  const SizedBox(height: Dimensions.space40),
                ],
              ),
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

  Widget menuPopItem({required String text, required bool isSelected}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          text,
          style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor()),
        ),
        if (isSelected) ...[
          Icon(
            Icons.check_rounded,
            color: MyColor.getPrimaryTextColor(),
          )
        ]
      ],
    );
  }
}
