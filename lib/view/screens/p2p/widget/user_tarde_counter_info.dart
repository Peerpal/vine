import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/p2p/p2p_my_profile_controller.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/model/p2p/p2p_trade_profile_details_response_model.dart';
import 'package:vinance/data/model/user/user_model.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';

import 'package:get/get.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';

class UserTradeCounterInfo extends StatelessWidget {
  final AdvertiserWidget? widgets;
  final FeedbackDetails? feedBack;
  final P2pMyProfileController controller;
  const UserTradeCounterInfo({
    super.key,
    required this.controller,
    this.widgets,
    this.feedBack,
  });
  @override
  Widget build(BuildContext context) {
    var widgets = this.widgets;
    return Stack(
      children: [
        SizedBox(
          height: controller.showMoreWidget == true ? null : 250,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Container(
              margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space5, vertical: Dimensions.space10),
              decoration: BoxDecoration(
                color: MyColor.getScreenBgSecondaryColor(),
                // border: Border.all(color: MyColor.getPrimaryColor()),
                // borderRadius: BorderRadius.circular(Dimensions.cardRadius2),
              ),
              child: Column(
                children: [
                  //Deposit and withdraw
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MyStrings.lastTrade.tr.toTitleCase(),
                                style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                              ),
                              verticalSpace(Dimensions.space15),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 600),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          MyUtils.timeAgo(widgets?.lastTrade ?? ''),
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Container(
                            height: 30,
                            width: 2,
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            color: MyColor.getBorderColor(),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  MyStrings.runningTrade.tr.toTitleCase(),
                                  style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                                ),
                                verticalSpace(Dimensions.space15),
                                AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 600),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          "${widgets?.runningTrade}",
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MyStrings.completeTrade.tr.toTitleCase(),
                                style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                              ),
                              verticalSpace(Dimensions.space15),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 600),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          "${widgets?.completedTrade}",
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Container(
                            height: 30,
                            width: 2,
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            color: MyColor.getBorderColor(),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  MyStrings.reportedTrade.tr.toTitleCase(),
                                  style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                                ),
                                verticalSpace(Dimensions.space15),
                                AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 600),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          "${widgets?.reportedTrade}",
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //Compete order and Open Order
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MyStrings.totalTrade.tr.toTitleCase(),
                                style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                              ),
                              verticalSpace(Dimensions.space15),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 600),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          "${widgets?.reportedTrade}",
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Container(
                            height: 30,
                            width: 2,
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            color: MyColor.getBorderColor(),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  MyStrings.positiveFeedback.tr.toTitleCase(),
                                  style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                                ),
                                verticalSpace(Dimensions.space15),
                                AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 600),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          "${feedBack?.positive}",
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //Cancel order and total order
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                MyStrings.negativeFeedback.tr.toTitleCase(),
                                style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                              ),
                              verticalSpace(Dimensions.space15),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 600),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          feedBack?.negative ?? '0',
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicHeight(
                          child: Container(
                            height: 30,
                            width: 2,
                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                            color: MyColor.getBorderColor(),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  MyStrings.totalFeedBack.tr.toTitleCase(),
                                  style: regularDefault.copyWith(color: MyColor.getSecondaryTextColor()),
                                ),
                                verticalSpace(Dimensions.space15),
                                AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 600),
                                    child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        child: Text(
                                          feedBack?.total ?? '0',
                                          style: regularMediumLarge.copyWith(
                                            color: MyColor.getPrimaryTextColor(),
                                          ),
                                        ))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //Space
                  verticalSpace(Dimensions.space50)
                ],
              ),
            ),
          ),
        ),
        //hide show more
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Container(
            margin: EdgeInsetsDirectional.symmetric(
              horizontal: Dimensions.space5,
              vertical: controller.showMoreWidget ? 10 : 0,
            ),
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  MyColor.getShadowColor().withValues(alpha: 0.1),
                ],
                stops: const [0.0, 1.0],
              ),
              border: Border(
                bottom: BorderSide(color: MyColor.getPrimaryColor()),
              ),
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(Dimensions.cardRadius2), bottomRight: Radius.circular(Dimensions.cardRadius2)),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: IconButton(
                  onPressed: () {
                    controller.changeShowMoreWidgetState();
                  },
                  icon: !controller.showMoreWidget
                      ? Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: MyColor.getPrimaryTextColor(),
                          size: Dimensions.space30,
                        )
                      : Icon(
                          Icons.keyboard_arrow_up_rounded,
                          color: MyColor.getPrimaryTextColor(),
                          size: Dimensions.space30,
                        )),
            ),
          ),
        )
      ],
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

  Row checkRow({required String title, required String isCheck, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (isCheck == "1") ...[
          const Icon(Icons.check, size: Dimensions.space15, color: MyColor.greenSuccessColor)
        ] else ...[
          const Icon(Icons.close, size: Dimensions.space15, color: MyColor.redCancelTextColor),
        ],
        horizontalSpace(Dimensions.space5),
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
      ],
    );
  }
}
