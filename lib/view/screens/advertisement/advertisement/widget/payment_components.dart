import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/advertisement_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_response.dart';
import 'package:vinance/view/components/animated_widget/expanded_widget.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/dropdown/generic_drop_down.dart';
import 'package:vinance/view/components/text-form-field/custom_widget_text_field.dart';
import 'package:vinance/view/screens/trade_page/screen/buy_sell_screen/widgets/trade_buy_sell_text_field.dart';

class PaymentComponents extends StatefulWidget {
  const PaymentComponents({super.key});

  @override
  State<PaymentComponents> createState() => _PaymentComponentsState();
}

class _PaymentComponentsState extends State<PaymentComponents> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdvertisementController>(builder: (controller) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
        margin: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.defaultRadius)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                color: MyColor.getScreenBgSecondaryColor(),
                borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        controller.selectedPaymentMethods.isEmpty
                            ? const Text(MyStrings.selectOne)
                            : Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(controller.selectedPaymentMethods.length, (index) {
                                      return GestureDetector(
                                        onTap: () {
                                          controller.modification(controller.selectedPaymentMethods[index], true);
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space5, vertical: Dimensions.space2),
                                          margin: const EdgeInsets.only(right: Dimensions.space5),
                                          decoration: BoxDecoration(color: MyColor.primaryColor.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(Dimensions.defaultRadius)),
                                          child: Text(
                                            (controller.selectedPaymentMethods[index].name ?? "").toCapitalized(),
                                            style: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ),
                        const Icon(Icons.arrow_drop_down, color: MyColor.primaryColor),
                      ],
                    ),
                  ),
                  ExpandedSection(
                    expand: isExpanded,
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 40, maxHeight: 80),
                      margin: const EdgeInsets.only(top: 10),
                      child: ListView.builder(
                        itemCount: controller.paymentMethods.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                isExpanded = !isExpanded;
                              });
                              controller.modification(controller.paymentMethods[index], false);
                            },
                            child: Container(
                              padding: const EdgeInsets.only(bottom: Dimensions.space8),
                              decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor()),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(shape: BoxShape.circle, color: controller.selectedPaymentMethods.contains(controller.paymentMethods[index]) ? MyColor.greenSuccessColor.withValues(alpha: 0.3) : MyColor.primaryColor300),
                                    child: Icon(
                                      controller.selectedPaymentMethods.contains(controller.paymentMethods[index]) ? Icons.check : Icons.arrow_right_rounded,
                                      color: MyColor.primaryColor,
                                      size: 14,
                                    ),
                                  ),
                                  const SizedBox(width: Dimensions.space5),
                                  Text(
                                    (controller.paymentMethods[index].name ?? "").toTitleCase(),
                                    style: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: Dimensions.space20),
            GenericDropdown<PaymentWindow>(
              displayItem: (t) => t.id != '-1' ? '${t.minute} ${MyStrings.minute.tr}' : t.minute ?? "",
              list: controller.paymentWindow,
              selectedValue: controller.selectedPaymentWindow.id != '-1' ? controller.selectedPaymentWindow : null,
              bgColor: MyColor.getScreenBgSecondaryColor(),
              title: MyStrings.paymentWindow,
              titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
              onChanged: (value) {
                if (value != null) {
                  controller.changePaymentWindow(value);
                }
              },
            ),
            const SizedBox(height: Dimensions.space20),
            GenericDropdown<String>(
              displayItem: (t) => t,
              list: controller.priceTypeList,
              selectedValue: controller.selectedPriceType,
              bgColor: MyColor.getScreenBgSecondaryColor(),
              title: MyStrings.pricingType,
              titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
              onChanged: (value) {
                if (value != null) {
                  controller.changePriceType(value);
                }
              },
            ),
            const SizedBox(height: Dimensions.space20),
            if (controller.selectedPriceType.toLowerCase() == "margin") ...[
              TradeBuySellWidgetTextField(
                controller: controller.marginController,
                verticalSpace: Dimensions.space5,
                onChanged: (v) {
                  controller.getMarginPrice().toString();
                controller.update();
                },
                // readOnly: true,
                hintText: MyStrings.margin.tr,
                
                prefixWidget: GestureDetector(
                  onTap: () {
                    controller.increaseOrDecreaseSellStopCounter(isIncrease: false, isLongPress: false);
                  },
                  onLongPress: () {
                   controller.increaseOrDecreaseSellStopCounter(isIncrease: false, isLongPress: true);
                  },
                  onLongPressEnd: (_) {
                    controller.stopLongPress();
                  },
                  child: Container(
                    color: MyColor.getScreenBgSecondaryColor(),
                    padding: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space10),
                    child: Icon(
                      Icons.remove,
                      size: Dimensions.space20,
                      color: MyColor.getTextFieldHintColor(),
                    ),
                  ),
                ),
                suffixWidget: GestureDetector(
                  onTap: () {
                   controller.increaseOrDecreaseSellStopCounter(isIncrease: true, isLongPress: false);
                  },
                   onLongPress: () {
                   controller.increaseOrDecreaseSellStopCounter(isIncrease: true, isLongPress: true);
                  },
                  onLongPressEnd: (_) {
                    controller.stopLongPress();
                  },
                  child: Container(
                    color: MyColor.getScreenBgSecondaryColor(),
                    padding: const EdgeInsetsDirectional.symmetric(vertical: Dimensions.space10),
                    child: Icon(
                      Icons.add,
                      size: Dimensions.space20,
                      color: MyColor.getTextFieldHintColor(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Dimensions.space20),
            ],
            CustomWidgetTextField(
              hintText: controller.getMarginPrice().toString(),
              onChanged: (v) {},
              labelText: MyStrings.price,
              inputTextAlign: TextAlign.start,
              padding: EdgeInsets.zero,
              readOnly: true,
            ),
            const SizedBox(height: Dimensions.space5),
            Text('1 ${controller.selectedAsset.symbol}=${controller.price} ${controller.currency}', style: lightSmall.copyWith(color: MyColor.colorGreen)),
            const SizedBox(height: Dimensions.space20),
            Row(
              children: [
                Expanded(
                  child: CustomWidgetTextField(
                    hintText: '0',
                    onChanged: (v) {},
                    labelText: MyStrings.minimumAmount,
                    inputTextAlign: TextAlign.start,
                    padding: EdgeInsets.zero,
                    controller: controller.minimumAmount,
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9+]'))],
                    textInputType: TextInputType.number,
                    suffixWidget: Container(
                      padding: const EdgeInsets.only(right: Dimensions.space5),
                      child: Text(controller.selectedFiat.symbol ?? ''),
                    ),
                  ),
                ),
                const SizedBox(width: Dimensions.space20),
                Expanded(
                  child: CustomWidgetTextField(
                    hintText: '0',
                    onChanged: (v) {},
                    controller: controller.maximumAmount,
                    labelText: MyStrings.maximumAmount,
                    inputTextAlign: TextAlign.start,
                    padding: EdgeInsets.zero,
                    textInputType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9+]'))],
                    suffixWidget: Container(
                      padding: const EdgeInsets.only(right: Dimensions.space5),
                      child: Text(controller.selectedFiat.symbol ?? ''),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Dimensions.space40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    flex: 1,
                    child: RoundedButton(
                        isOutlined: true,
                        color: MyColor.getScreenBgSecondaryColor(),
                        borderColor: MyColor.getPrimaryColor(),
                        isColorChange: true,
                        text: MyStrings.prev,
                        onPress: () {
                          controller.changeStep(0);
                        })),
                const SizedBox(width: Dimensions.space10),
                Expanded(
                  flex: 1,
                  child: RoundedButton(
                    text: MyStrings.next,
                    isLoading: controller.isSubmitLoading,
                    onPress: () {
                      controller.saveStep2();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
