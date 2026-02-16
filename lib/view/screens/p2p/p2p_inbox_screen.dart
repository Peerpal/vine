import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:vinance/core/packages/flutter_chat_bubble/chat_bubble.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/p2p/p2p_details_controller.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/components/text-form-field/custom_text_field.dart';
import 'package:get/get.dart';

class P2pInboxScreen extends StatefulWidget {
  const P2pInboxScreen({super.key});

  @override
  State<P2pInboxScreen> createState() => _P2pInboxScreenState();
}

class _P2pInboxScreenState extends State<P2pInboxScreen> {
  TextEditingController msgController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {});
  }

  @override
  Widget build(BuildContext context) {
    //

    getSenderView(CustomClipper clipper, BuildContext context, dynamic item) => AnimatedContainer(
          duration: const Duration(microseconds: 500),
          curve: Curves.easeIn,
          child: ChatBubble(
            clipper: clipper,
            alignment: Alignment.topRight,
            margin: const EdgeInsets.only(top: 5),
            backGroundColor: MyColor.primaryColor,
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
              child: HtmlWidget('${item.message}', textStyle: const TextStyle(color: Colors.white)),
            ),
          ),
        );

    getReceiverView(CustomClipper clipper, BuildContext context, dynamic item) => AnimatedContainer(
          duration: const Duration(microseconds: 500),
          curve: Curves.easeIn,
          alignment: Alignment.topLeft,
          child: ChatBubble(
            clipper: clipper,
            alignment: Alignment.topLeft,
            margin: const EdgeInsets.only(top: 5),
            backGroundColor: Colors.black87,
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
              child: HtmlWidget('${item.message}', textStyle: const TextStyle(color: Colors.white)),
            ),
          ),
        );

    //
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.tradeInbox.tr,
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
                    Get.find<P2pDetailsController>().loadDetails(shouldLoading: true);
                  },
                  icon: Icon(Icons.refresh, color: MyColor.getAppBarContentColor()),
                ),
              ),
            ),
          ),
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<P2pDetailsController>(builder: (controller) {
        return Padding(
          padding: Dimensions.screenPaddingHV,
          child: controller.isLoading
              ? const HistoryListDataShimmer(length: 10, isChatHistory: true)
              : controller.messages.isEmpty && controller.isLoading == false
                  ? const Center(
                      child: NoDataWidget(text: MyStrings.noMessageFound),
                    )
                  : ListView.builder(
                      reverse: true,
                      controller: controller.scrollController,
                      itemCount: controller.messages.length,
                      itemBuilder: (context, index) {
                        final item = controller.messages[index];
                        return item.senderId == controller.userId
                            ? getSenderView(
                                ChatBubbleClipper5(type: BubbleType.sendBubble, secondRadius: Dimensions.space50),
                                context,
                                item,
                              )
                            : getReceiverView(
                                ChatBubbleClipper5(type: BubbleType.receiverBubble, secondRadius: Dimensions.space50),
                                context,
                                item,
                              );
                      },
                    ),
        );
      }),
      bottomNavigationBar: GetBuilder<P2pDetailsController>(builder: (controller) {
        return AnimatedContainer(
          padding: EdgeInsetsDirectional.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          duration: const Duration(milliseconds: 500),
          curve: Curves.decelerate,
          // height: MediaQuery.of(context).size.height * 0.2,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
            color: MyColor.getNavBarBgColor(),
            border: Border(top: BorderSide(color: MyColor.getBorderColor())),
          ),
          child: Container(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller.trade.status != AppStatus.P2P_AD_COMPLETED) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 5,
                        child: CustomTextField(
                          animatedLabel: false,
                          needOutlineBorder: true,
                          hintText: controller.isSubmitLoading ? "${MyStrings.sending.tr}...." : MyStrings.sendAMessage,
                          onChanged: (value) {},
                          textInputType: TextInputType.emailAddress,
                          inputAction: TextInputAction.next,
                          controller: msgController,
                          validator: (value) {
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: Dimensions.space10),
                      Expanded(
                        flex: 1,
                        child: Ink(
                          decoration: ShapeDecoration(
                            color: MyColor.getPrimaryColor(),
                            shape: const CircleBorder(),
                          ),
                          child: FittedBox(
                            child: IconButton(
                              onPressed: () {
                                if (msgController.text.isNotEmpty) {
                                  controller.sendMessage(msgController.text);
                                  msgController.text = "";
                                }
                              },
                              icon: controller.isSubmitLoading
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 1,
                                        color: MyColor.getPrimaryColor(),
                                      ),
                                    )
                                  : const Icon(Icons.send, size: 16),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ] else ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(MyStrings.trade.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
                      const SizedBox(width: Dimensions.space5),
                      Text(MyUtils.getTradeStatus(controller.trade.status ?? '0'), style: boldLarge.copyWith(color: MyUtils.getTradeStatusColor(controller.trade.status ?? '0'))),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      }),
    );
  }
}
