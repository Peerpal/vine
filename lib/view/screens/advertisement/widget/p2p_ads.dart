import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';
import 'package:vinance/view/screens/advertisement/widget/status_widget.dart';
import 'package:get/get.dart';

class P2pAdsDetails extends StatefulWidget {
  final AdvertisementModel ads;

  const P2pAdsDetails({super.key, required this.ads});

  @override
  State<P2pAdsDetails> createState() => _P2pAdsDetailsState();
}

class _P2pAdsDetailsState extends State<P2pAdsDetails> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
      decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.cardRadius1)),
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(RouteHelper.p2pUserProfileScreen, arguments: widget.ads.user?.id?.toString());
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(color: MyColor.primaryColor, shape: BoxShape.circle),
                      child: Text(
                        '${widget.ads.user?.firstname?[0] ?? ''}${widget.ads.user?.lastname?[0] ?? ''}',
                        style: boldDefault.copyWith(color: MyColor.colorWhite),
                      ),
                    ),
                    const SizedBox(width: Dimensions.space10),
                    CardColumn(
                      header: '${widget.ads.user?.getFullName()}',
                      body: "${widget.ads.totalTrade} | ${StringConverter.formatInt(widget.ads.totalTrade.toString()) > 0 ? '${((StringConverter.formatInt(widget.ads.tradesCount.toString()) / StringConverter.formatInt(widget.ads.totalTrade.toString())) * 100).toPrecision(2)}% ${MyStrings.completed} ' : '0% ${MyStrings.completed}'}",
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text.rich(
                    TextSpan(
                      text: MyStrings.trade.tr,
                      style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                      children: [
                        TextSpan(text: "(${Get.find<ApiClient>().getChargePercent(isUserCharge: false)}% ${MyStrings.fee.tr})", style: regularDefault.copyWith(color: MyColor.primaryColor)),
                      ],
                    ),
                  ),
                  const SizedBox(height: Dimensions.space10),
                  AdvertisementStatus(status: widget.ads.type == AppStatus.P2P_AD_TYPE_BUY ? AppStatus.P2P_TRADE_SIDE_SELL : AppStatus.P2P_TRADE_SIDE_BUY, isType: true),
                ],
              )
            ],
          ),
          const SizedBox(height: Dimensions.space20),
          row(title: MyStrings.paymentWindow, subtitle: '${widget.ads.paymentWindow?.minute} ${MyStrings.minute.tr}'),
          const SizedBox(height: Dimensions.space15),
          row(title: MyStrings.price, subtitle: '${StringConverter.formatNumberPrecision(widget.ads.price ?? '', precision: 8)} ${widget.ads.fiat?.symbol}/${widget.ads.asset?.symbol}'),
          const SizedBox(height: Dimensions.space15),
          row(title: MyStrings.available, subtitle: '${widget.ads.balance} ${widget.ads.asset?.symbol} '),
          row(title: MyStrings.availableLimit, subtitle: '${StringConverter.formatNumberPrecision(widget.ads.minimumAmount ?? "0")} - ${StringConverter.formatNumberPrecision(widget.ads.maximumAmount ?? "0")} ${widget.ads.fiat?.symbol}'),
          const SizedBox(height: Dimensions.space10),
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
                        widget.ads.paymentMethods?.length ?? 0,
                        (index) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const SizedBox(width: Dimensions.space10),
                              Text(
                                widget.ads.paymentMethods?[index].paymentMethod?.name ?? '',
                                style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                              ),
                              const SizedBox(width: Dimensions.space5),
                              Container(height: 10, width: 2, color: widget.ads.paymentMethods?[index].paymentMethod?.brandingColor == null ? MyColor.getPrimaryColor() : MyUtils.hexToColor(widget.ads.paymentMethods?[index].paymentMethod?.brandingColor ?? '')),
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
        ],
      ),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 2, child: Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
        Expanded(flex: 3, child: Text(subtitle, textAlign: TextAlign.end, style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor()))),
      ],
    );
  }

  Row statusRow({required String title, required Widget status}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
        status,
      ],
    );
  }
}
