import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:vinance/core/helper/date_converter.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/p2p/p2p_details_controller.dart';
import 'package:vinance/data/controller/pusher_controller/pusher_p2p_chat_service_controller.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/dialog/app_dialog.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/timer/otp_timer.dart';
import 'package:vinance/view/components/will_pop_widget.dart';
import 'package:vinance/view/screens/advertisement/widget/status_widget.dart';
import 'package:vinance/view/screens/p2p/widget/feedback_form.dart';
import 'package:vinance/view/screens/p2p/widget/user_info.dart';

class P2POrderDetailsScreen extends StatefulWidget {
  const P2POrderDetailsScreen({super.key});

  @override
  State<P2POrderDetailsScreen> createState() => _P2POrderDetailsScreenState();
}

class _P2POrderDetailsScreenState extends State<P2POrderDetailsScreen> {
  @override
  void initState() {
    Get.put(P2pRepo());
    final controller = Get.put(P2pDetailsController(tradeId: Get.arguments));
    final pusher = PusherP2pChatServiceController(apiClient: Get.find());
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.loadDetails(shouldLoading: true).then((v) {
        pusher.initPusher('p2p-message-${controller.trade.id}-${controller.userId}');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.tradeInformation,
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: Dimensions.space15),
            child: Ink(
              decoration: ShapeDecoration(color: MyColor.getAppBarBackgroundColor(), shape: const CircleBorder()),
              child: FittedBox(
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Get.toNamed(RouteHelper.p2pChatScreen, arguments: Get.arguments);
                  },
                  icon: Icon(Icons.chat_bubble_outline, color: MyColor.getAppBarContentColor()),
                ),
              ),
            ),
          ),
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<P2pDetailsController>(
        builder: (controller) {
          return RefreshIndicator(
            color: MyColor.colorWhite,
            backgroundColor: MyColor.primaryColor,
            onRefresh: () async {
              controller.loadDetails();
            },
            child: controller.isLoading
                ? const CustomLoader(isFullScreen: true)
                : SingleChildScrollView(
                    physics: const ClampingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                    padding: Dimensions.screenPaddingHV,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // order status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
                          child: Column(children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(MyStrings.order.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
                                          const SizedBox(width: Dimensions.space5),
                                          Text(MyUtils.getTradeStatus(controller.trade.status ?? '0'), style: semiBoldDefault.copyWith(color: MyUtils.getTradeStatusColor(controller.trade.status ?? '0'))),
                                        ],
                                      ),
                                      verticalSpace(Dimensions.space5),
                                      Text.rich(
                                        TextSpan(
                                          text: MyUtils.getAdsType(controller.trade.ad?.userId == controller.userId ? (controller.trade.ad?.type ?? '') : (controller.trade.type ?? '')),
                                          style: regularDefault.copyWith(color: MyColor.getPrimaryTextColor()),
                                          children: [
                                            TextSpan(
                                              text: ' ${StringConverter.formatNumberPrecision(controller.trade.assetAmount ?? "")} ${controller.trade.ad?.asset?.symbol} ',
                                              style: semiBoldDefault.copyWith(color: MyColor.redCancelTextColor),
                                            ),
                                            TextSpan(
                                              text: ' ${MyStrings.with_}'.tr,
                                              style: semiBoldDefault.copyWith(color: MyColor.getPrimaryTextColor()),
                                            ),
                                            TextSpan(
                                              text: ' ${StringConverter.formatNumberPrecision(controller.trade.fiatAmount ?? "0")} ${controller.trade.ad?.fiat?.symbol}',
                                              style: semiBoldDefault.copyWith(color: MyColor.greenSuccessColor),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                if (controller.trade.status == AppStatus.P2P_TRADE_PENDING) ...[
                                  if (MyUtils.calculateDurationFromMin(controller.timeLeftInMin) == 0 && controller.isBuyer == false)
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsetsDirectional.only(start: Dimensions.space2),
                                        child: RoundedButton(
                                          borderColor: MyColor.redCancelTextColor,
                                          text: MyStrings.cancel,
                                          isLoading: controller.isCancelLoading,
                                          onPress: () {
                                            controller.cancelTrade();
                                          },
                                          verticalPadding: 4,
                                          horizontalPadding: 8,
                                          isOutlined: true,
                                        ),
                                      ),
                                    ),
                                ]
                              ],
                            ),
                            if (MyUtils.calculateDurationFromMin(controller.timeLeftInMin) != 0 && controller.trade.status == AppStatus.P2P_TRADE_PENDING) ...[
                              verticalSpace(Dimensions.space10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      controller.isBuyer ? MyStrings.sellerCancelTradePermissionMsg.tr : MyStrings.cancelTradePermissionMsg.tr,
                                      style: regularSmall.copyWith(
                                        color: MyColor.getContentTextColor(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        CountDownTimer(
                                          onTimeComplete: () {
                                            Future.delayed(const Duration(milliseconds: 1000), () {
                                              controller.loadDetails();
                                            });
                                          },
                                          textStyle: boldExtraLarge.copyWith(color: MyColor.redCancelTextColor),
                                          duration: MyUtils.calculateDurationFromMin(controller.timeLeftInMin),
                                        ),
                                        horizontalSpace(Dimensions.space3),
                                        Text(MyStrings.minute.tr, style: regularSmall.copyWith(color: MyColor.getPrimaryColor()))
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ]),
                        ),
                        const SizedBox(height: Dimensions.space10),

                        Text(MyStrings.tradeInformation.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                        const SizedBox(height: Dimensions.space10),
                        //trade information
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
                          child: Column(
                            children: [
                              statusRow(title: MyStrings.type, status: AdvertisementStatus(status: controller.trade.ad?.userId == controller.userId ? (controller.trade.ad?.type ?? '') : (controller.trade.type ?? ''), isType: true)),
                              const SizedBox(height: Dimensions.space15),
                              row(title: MyStrings.orderID, subtitle: controller.trade.uid ?? ''),
                              const SizedBox(height: Dimensions.space10),
                              row(title: MyStrings.fiatAmount, subtitle: '${controller.trade.fiatAmount} ${controller.trade.ad?.fiat?.symbol}'),
                              const SizedBox(height: Dimensions.space15),
                              row(title: MyStrings.assetAmount, subtitle: '${controller.trade.assetAmount} ${controller.trade.ad?.asset?.symbol}'),
                              const SizedBox(height: Dimensions.space15),
                              row(title: MyStrings.rate, subtitle: '${StringConverter.formatNumberPrecision(controller.trade.price ?? '', precision: 8)} ${controller.trade.ad?.fiat?.symbol}/${controller.trade.ad?.asset?.symbol} '),
                              const SizedBox(height: Dimensions.space10),
                              row(title: MyStrings.time, subtitle: DateConverter.convertIsoToString(controller.trade.createdAt ?? '')),
                              const SizedBox(height: Dimensions.space10),
                            ],
                          ),
                        ),
                        // payment information

                        const SizedBox(height: Dimensions.space10),
                        Text(MyStrings.paymentInformation.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),

                        const SizedBox(height: Dimensions.space10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
                          child: Column(
                            children: [
                              row(title: MyStrings.name, subtitle: controller.trade.paymentMethod?.name ?? ''),
                              const SizedBox(height: Dimensions.space10),
                              Column(
                                children: List.generate(
                                  controller.details.sellerPaymentMethod?.userData?.length ?? 0,
                                  (index) {
                                    final method = controller.details.sellerPaymentMethod?.userData![index];
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: Dimensions.space10),
                                      child: row(title: method?.name ?? '', subtitle: method?.value ?? ''),
                                    );
                                  },
                                ),
                              ),
                              row(title: MyStrings.remark, subtitle: controller.details.sellerPaymentMethod?.remark ?? ''),
                            ],
                          ),
                        ),
                        // buyer information
                        const SizedBox(height: Dimensions.space10),
                        Text(
                          '${controller.isBuyer ? MyStrings.seller.tr : MyStrings.buyer.tr} ${MyStrings.information.tr}',
                          style: boldDefault.copyWith(color: !controller.isBuyer ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                        ),
                        const SizedBox(height: Dimensions.space10),
                        UserInfo(user: controller.isBuyer ? controller.trade.seller : controller.trade.buyer),
                        // PaymentDetails information
                        const SizedBox(height: Dimensions.space10),
                        Text(MyStrings.paymentDetails.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                        const SizedBox(height: Dimensions.space10),
                        HtmlWidget(controller.trade.ad?.paymentDetails ?? ''),
                        // Terms and Conditions
                        const SizedBox(height: Dimensions.space10),
                        Text(MyStrings.terms.tr, style: boldDefault.copyWith(color: MyColor.primaryColor)),
                        const SizedBox(height: Dimensions.space10),
                        HtmlWidget(controller.trade.ad?.termsOfTrade ?? ''),
                        if (controller.details.tradeFeedback != null) ...[
                          const SizedBox(height: Dimensions.space10),
                          Row(
                            children: [
                              Text.rich(
                                TextSpan(
                                  text: MyStrings.feedback.tr,
                                  children: [
                                    TextSpan(
                                      text: controller.details.tradeFeedback?.type == "1" ? " (${MyStrings.positive.tr})" : " (${MyStrings.negative.tr})",
                                      style: regularSmall.copyWith(color: controller.details.tradeFeedback?.type == "1" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                                    )
                                  ],
                                  style: boldDefault.copyWith(color: MyColor.primaryColor),
                                ),
                              ),
                              horizontalSpace(Dimensions.space10),
                              if (controller.details.feedbackAbility?.toString() == "true") ...[
                                InkWell(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusMax),
                                  onTap: () {
                                    controller.feedBackDelete(feedbackID: controller.details.tradeFeedback?.id ?? "");
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(Dimensions.space5),
                                    child: (controller.isDeleteFeedBack)
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: MyColor.redCancelTextColor,
                                            ),
                                          )
                                        : const Icon(
                                            Icons.delete,
                                            color: MyColor.redCancelTextColor,
                                            size: Dimensions.space20,
                                          ),
                                  ),
                                ),
                              ]
                            ],
                          ),
                          const SizedBox(height: Dimensions.space5),
                          Text(controller.details.tradeFeedback?.comment ?? "", style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
                          const SizedBox(height: Dimensions.space10),
                        ],
                      ],
                    ),
                  ),
          );
        },
      ),
      bottomNavigationBar: GetBuilder<P2pDetailsController>(builder: (controller) {
        // Determine when to hide the bottomNavigationBar
        bool shouldHideBottomNavBar = true;

        if (controller.isBuyer && controller.trade.status == AppStatus.P2P_TRADE_PENDING) {
          shouldHideBottomNavBar = false;
        }
        if (controller.isBuyer == false && controller.trade.status == AppStatus.P2P_TRADE_PAID) {
          shouldHideBottomNavBar = false;
        }

        if (controller.details.feedbackAbility == "true" && controller.details.tradeFeedback == null && controller.trade.status == AppStatus.P2P_TRADE_COMPLETED) {
          shouldHideBottomNavBar = false;
        }

        printx(controller.details.feedbackAbility);

        if (shouldHideBottomNavBar) {
          return const SizedBox();
        }

        return AnimatedContainer(
          padding: EdgeInsetsDirectional.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          duration: const Duration(milliseconds: 500),
          curve: Curves.decelerate,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
            color: MyColor.getNavBarBgColor(),
            border: Border(top: BorderSide(color: MyColor.getBorderColor())),
          ),
          child: Container(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (controller.isBuyer == true && controller.trade.status == AppStatus.P2P_TRADE_PENDING) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: RoundedButton(
                          isColorChange: true,
                          color: MyColor.redCancelTextColor,
                          borderColor: MyColor.redCancelTextColor,
                          text: MyStrings.cancel,
                          textColor: MyColor.redCancelTextColor,
                          isLoading: controller.isCancelLoading,
                          onPress: () {
                            AppDialog().warningAlertDialog(
                              context,
                              () {
                                controller.cancelTrade();
                              },
                              msgText: MyStrings.cancelTradeMessage.tr,
                            );
                          },
                          verticalPadding: 4,
                          horizontalPadding: 8,
                          isOutlined: true,
                        ),
                      ),
                      const SizedBox(width: Dimensions.space20),
                      Expanded(
                        child: RoundedButton(
                          color: MyColor.greenSuccessColor,
                          text: MyStrings.paid,
                          isLoading: controller.isSubmitLoading,
                          onPress: () {
                            AppDialog().warningAlertDialog(
                              context,
                              () {
                                controller.paid();
                              },
                              msgText: MyStrings.paidTradeMessage.tr,
                            );
                          },
                          verticalPadding: 4,
                          horizontalPadding: 8,
                        ),
                      ),
                    ],
                  ),
                ],
                if (controller.isBuyer == false && controller.trade.status == AppStatus.P2P_TRADE_PAID) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: RoundedButton(
                          isColorChange: true,
                          color: MyColor.redCancelTextColor,
                          borderColor: MyColor.redCancelTextColor,
                          text: MyStrings.dispute,
                          textColor: MyColor.redCancelTextColor,
                          isLoading: controller.isDisputeLoading,
                          onPress: () {
                            AppDialog().warningAlertDialog(
                              context,
                              () {
                                controller.disputeTrade();
                              },
                              msgText: MyStrings.disputeTradeMessage.tr,
                            );
                          },
                          verticalPadding: 4,
                          horizontalPadding: 8,
                          isOutlined: true,
                        ),
                      ),
                      const SizedBox(width: Dimensions.space20),
                      Expanded(
                        child: RoundedButton(
                          color: MyColor.greenSuccessColor,
                          text: MyStrings.release,
                          isLoading: controller.isSubmitLoading,
                          onPress: () {
                            AppDialog().warningAlertDialog(
                              context,
                              () {
                                controller.releaseTrade();
                              },
                              msgText: MyStrings.releaseTradeMessage.tr,
                            );
                          },
                          verticalPadding: 4,
                          horizontalPadding: 8,
                        ),
                      ),
                    ],
                  ),
                ],
                if (controller.details.feedbackAbility?.toString() == "true" && controller.trade.status == AppStatus.P2P_TRADE_COMPLETED && controller.details.tradeFeedback == null) ...[
                  Text(
                    MyStrings.feedback.tr,
                    style: boldDefault.copyWith(color: MyColor.primaryColor),
                  ),
                  const SizedBox(height: Dimensions.space10),
                  const FeedbackForm(),
                ]
              ],
            ),
          ),
        );
      }),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
        Expanded(
          child: Text(
            subtitle,
            textAlign: TextAlign.end,
            style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor()),
          ),
        ),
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
