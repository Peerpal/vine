import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/p2p/p2p_request_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/dropdown/generic_drop_down.dart';
import 'package:vinance/view/components/text-form-field/custom_widget_text_field.dart';

class P2PTradeRequestScreen extends StatefulWidget {
  const P2PTradeRequestScreen({super.key});

  @override
  State<P2PTradeRequestScreen> createState() => _P2PTradeRequestScreenState();
}

class _P2PTradeRequestScreenState extends State<P2PTradeRequestScreen> {
  @override
  void initState() {
    Get.put(P2pRepo());
    final controller = Get.put(P2pRequestController(tradeId: Get.arguments[0], type: Get.arguments[1]));
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.loadDetails(shouldLoading: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.tradeRequest,
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
        actions: [
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<P2pRequestController>(
        builder: (controller) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            padding: Dimensions.screenPaddingHV,
            child: controller.isLoading
                ? SizedBox(height: context.height / 2, width: context.width, child: const CustomLoader())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: Dimensions.space10),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                        decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.cardRadius1)),
                        margin: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(MyStrings.advertiser.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                            const SizedBox(height: Dimensions.space10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.toNamed(RouteHelper.p2pUserProfileScreen, arguments: controller.advertisement.user?.id?.toString());
                                    },
                                    child: Row(
                                      children: [
                                        Flexible(
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: const BoxDecoration(color: MyColor.primaryColor, shape: BoxShape.circle),
                                            child: Text(
                                              '${controller.advertisement.user?.firstname?[0] ?? ''}${controller.advertisement.user?.lastname?[0] ?? ''}',
                                              style: boldDefault.copyWith(color: MyColor.colorWhite),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: Dimensions.space10),
                                        Flexible(
                                          child: CardColumn(
                                            header: '${controller.advertisement.user?.firstname} ${controller.advertisement.user?.lastname}',
                                            body: "${controller.advertisement.totalTrade} | ${StringConverter.formatInt(controller.advertisement.totalTrade.toString()) > 0 ? '${(StringConverter.formatInt(controller.advertisement.tradesCount.toString()) / StringConverter.formatInt(controller.advertisement.totalTrade.toString())) * 100}% Completed ' : '0% Completed'}",
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space8, vertical: Dimensions.space2),
                                          decoration: BoxDecoration(
                                            color: MyColor.greenP,
                                            borderRadius: BorderRadius.circular(Dimensions.cardRadius2),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.thumb_up_alt_outlined, size: 14),
                                              const SizedBox(width: Dimensions.space5),
                                              Text('${controller.details.feedback?.positivePercentage}%', style: regularSmall.copyWith(color: MyColor.getLabelTextColor())),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: Dimensions.space10),
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space8, vertical: Dimensions.space2),
                                          decoration: BoxDecoration(
                                            color: MyColor.redCancelTextColor,
                                            borderRadius: BorderRadius.circular(Dimensions.cardRadius2),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              const Icon(Icons.thumb_down_alt_outlined, size: 14),
                                              const SizedBox(width: Dimensions.space5),
                                              Text('${controller.details.feedback?.negativePercentage}%', style: regularSmall.copyWith(color: MyColor.getLabelTextColor())),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: Dimensions.space20),
                            row(title: MyStrings.price, subtitle: '${controller.advertisement.asset?.rate} ${controller.advertisement.fiat?.symbol}'),
                            const SizedBox(height: Dimensions.space15),
                            row(title: MyStrings.paymentTimeLimit, subtitle: '${controller.advertisement.paymentWindow?.minute} ${MyStrings.minute.tr}'),
                            const SizedBox(height: Dimensions.space15),
                            row(title: MyStrings.available, subtitle: '${controller.details.coinWalletBalance} ${controller.advertisement.asset?.symbol}'),
                            const SizedBox(height: Dimensions.space15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(MyStrings.paymentMethod.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: List.generate(
                                          controller.advertisement.paymentMethods?.length ?? 0,
                                          (index) {
                                            return Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                const SizedBox(width: Dimensions.space10),
                                                Text(
                                                  controller.advertisement.paymentMethods?[index].paymentMethod?.name ?? '',
                                                  style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                                                ),
                                                const SizedBox(width: Dimensions.space5),
                                                Container(height: 10, width: 2, color: controller.advertisement.paymentMethods?[index].paymentMethod?.brandingColor == null ? MyColor.getPrimaryColor() : MyUtils.hexToColor(controller.advertisement.paymentMethods?[index].paymentMethod?.brandingColor ?? '')),
                                              ],
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Dimensions.space10),
                            Text(MyStrings.terms.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                            const SizedBox(height: Dimensions.space10),
                            HtmlWidget(controller.advertisement.termsOfTrade ?? '', textStyle: lightDefault.copyWith(color: MyColor.getLabelTextColor())),
                          ],
                        ),
                      ),
                      // request form
                      Text(MyStrings.advertiser.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                        width: double.infinity,
                        child: Column(
                          children: [
                            CustomWidgetTextField(
                              labelText: MyStrings.iWantToSell.tr,
                              controller: controller.sellController,
                              readOnly: false,
                              inputTextAlign: TextAlign.left,
                              textInputType: TextInputType.number,
                              inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*$'))],
                              suffixWidget: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // controller.setAmountToMax(walletType: walletType);
                                      FocusScope.of(context).unfocus();
                                    },
                                    child: Container(
                                      // color: MyColor.getScreenBgColor(),
                                      padding: const EdgeInsets.symmetric(vertical: Dimensions.space10, horizontal: Dimensions.space10),
                                      child: Text(
                                        controller.advertisement.asset?.symbol ?? '', // currency
                                        style: boldLarge.copyWith(color: MyColor.getPrimaryColor()),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              hintText: "".tr,
                              onChanged: (value) {
                                if (value.toString().isEmpty) {
                                  controller.calculateAmount(0, isSell: true);
                                } else {
                                  double amount = double.tryParse(value.toString()) ?? 0;
                                  controller.calculateAmount(amount, isSell: true);
                                }
                                return;
                              },
                              infText: '${MyStrings.available.tr}: ${controller.details.coinWalletBalance} ${controller.advertisement.asset?.symbol}',
                            ),
                            const SizedBox(height: Dimensions.space25),
                            CustomWidgetTextField(
                              labelText: MyStrings.iWillReceive.tr,
                              controller: controller.buyController,
                              readOnly: false,
                              inputTextAlign: TextAlign.left,
                              textInputType: TextInputType.number,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*$')),
                              ],
                              suffixWidget: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: Dimensions.space10, horizontal: Dimensions.space10),
                                      child: Text(
                                        controller.advertisement.fiat?.symbol ?? '', // currency
                                        style: boldLarge.copyWith(color: MyColor.getPrimaryColor()),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              hintText: "",
                              onChanged: (value) {
                                if (value.toString().isEmpty) {
                                  controller.calculateAmount(0, isSell: false);
                                } else {
                                  double amount = double.tryParse(value.toString()) ?? 0;
                                  controller.calculateAmount(amount, isSell: false);
                                }
                                return;
                              },
                              infText: "${MyStrings.limit.tr}: ${controller.advertisement.minimumAmount}-${controller.advertisement.maximumAmount} ${controller.advertisement.fiat?.symbol}",
                            ),
                            const SizedBox(height: Dimensions.space25),
                            GenericDropdown<PaymentMethodElement>(
                              title: MyStrings.receivingPaymentMethod,
                              displayItem: (value) => value.paymentMethod?.name ?? "",
                              list: controller.paymentMethods,
                              selectedValue: controller.selectedPaymentMethod,
                              onChanged: (value) {
                                if (value != null && value.id != "-1") {
                                  controller.selectPaymentMethod(value);
                                }
                                printx(value?.id);
                              },
                              paddingBottom: 5,
                              paddingTop: 5,
                            ),
                            const SizedBox(height: Dimensions.space20),
                            Row(
                              children: [
                                Expanded(child: RoundedButton(text: MyStrings.cancel, onPress: () {}, isOutlined: true, borderColor: MyColor.borderColor)),
                                const SizedBox(width: Dimensions.space20),
                                Expanded(
                                  child: RoundedButton(
                                    text: "${controller.details.type} ${controller.advertisement.asset?.symbol}".toUpperCase(),
                                    isLoading: controller.isSubmitLoading,
                                    onPress: () => controller.submit(),
                                    color: !controller.isValid
                                        ? MyColor.colorGrey
                                        : controller.details.type == "sell"
                                            ? MyColor.redCancelTextColor
                                            : MyColor.greenP,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Dimensions.space40),
                          ],
                        ),
                      )
                    ],
                  ),
          );
        },
      ),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
        Text(subtitle, style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor())),
      ],
    );
  }

  Row statusRow({required String title, required Widget status}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
        status,
      ],
    );
  }
}
