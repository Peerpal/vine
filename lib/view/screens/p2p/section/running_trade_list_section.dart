import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/date_converter.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/p2p/p2p_history_controller.dart';
import 'package:vinance/view/screens/advertisement/widget/status_widget.dart';
import 'package:vinance/view/screens/p2p/widget/trade_status.dart';

class RunningTradeListSection extends StatefulWidget {
  final P2pHistoryController controller;
  const RunningTradeListSection({super.key, required this.controller});

  @override
  State<RunningTradeListSection> createState() => _RunningTradeListSectionState();
}

class _RunningTradeListSectionState extends State<RunningTradeListSection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
      child: ListView.separated(
        itemCount: widget.controller.tradeList.length,
        shrinkWrap: true,
        separatorBuilder: (context, index) => const SizedBox(height: 15),
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        itemBuilder: (context, index) {
          final trade = widget.controller.tradeList[index];
          return GestureDetector(
            onTap: () => Get.toNamed(RouteHelper.p2pOrderDetailScreen, arguments: trade.id),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
              child: Column(
                children: [
                  statusRow(title: MyStrings.type, status: AdvertisementStatus(status: trade.ad?.userId == widget.controller.userId ? (trade.ad?.type ?? '') : (trade.type ?? ''), isType: true)),
                  const SizedBox(height: Dimensions.space10),
                  statusRow(title: MyStrings.status, status: TradeStatus(status: trade.status ?? '')),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.orderID, subtitle: trade.uid ?? ''),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.asset, subtitle: '${trade.assetAmount} ${trade.ad?.asset?.symbol}'),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.fiat, subtitle: '${trade.fiatAmount} ${trade.ad?.fiat?.symbol}'),
                  const SizedBox(height: Dimensions.space10),
                  row(
                    title: MyStrings.buyer,
                    subtitle: trade.buyerId != widget.controller.userId ? '${trade.buyer?.firstname} ${trade.buyer?.lastname}' : "ME",
                    subtitleStyle: regularDefault.copyWith(color: trade.buyerId != widget.controller.userId ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                  ),
                  const SizedBox(height: Dimensions.space10),
                  row(
                    title: MyStrings.seller,
                    subtitle: trade.sellerId != widget.controller.userId ? '${trade.seller?.firstname} ${trade.seller?.lastname}' : "ME",
                    subtitleStyle: regularDefault.copyWith(color: trade.buyerId == widget.controller.userId ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                  ),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.rate, subtitle: "${trade.price} ${trade.ad?.fiat?.symbol}/${trade.ad?.asset?.symbol}"),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.paymentMethod, subtitle: trade.paymentMethod?.name ?? ''),
                  const SizedBox(height: Dimensions.space10),
                  row(title: MyStrings.date, subtitle: DateConverter.convertIsoToString(trade.createdAt ?? "")),
                ],
              ),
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
        Expanded(
          child: Text(
            title.tr,
            style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
        ),
        Expanded(
          child: Text(
            subtitle.tr,
            style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor()),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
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
