import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/model/binary/binary_trade_response.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';

class BInaryTradeCard extends StatelessWidget {
  final TradeHistoryData trade;
  const BInaryTradeCard({super.key, required this.trade});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.defaultRadius)),
      padding: const EdgeInsets.all(Dimensions.space20),
      margin: const EdgeInsets.only(bottom: Dimensions.space10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardColumn(header: MyStrings.coinPair, body: trade.coinPairData?.symbol ?? ""),
              CardColumn(header: MyStrings.trx, body: trade.trx ?? "", alignmentEnd: true),
            ],
          ),
          const SizedBox(height: Dimensions.space8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardColumn(header: MyStrings.invest, body: "${trade.amount} ${trade.coinPairData?.coin?.symbol ?? ""}"),
              CardColumn(
                header: MyStrings.duration,
                body: () {
                  final durationInSeconds = int.tryParse(trade.duration ?? "0") ?? 0;
                  final minutes = durationInSeconds ~/ 60;
                  final seconds = durationInSeconds % 60;
                  return "$minutes:${seconds.toString().padLeft(2, '0')}";
                }(),
                alignmentEnd: true,
              ),
            ],
          ),
         
          const SizedBox(height: Dimensions.space8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardColumn(
                header: MyStrings.direction,
                body: trade.direction ?? "",
                bodyWidget: Row(
                  children: [
                    Icon(
                      trade.direction == "higher" ? Icons.arrow_upward : Icons.arrow_downward,
                      color: trade.direction == "higher" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor,
                      size: Dimensions.space20,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      (trade.direction ?? "").toUpperCase(),
                      style: regularSmall.copyWith(
                        color: MyColor.getPrimaryTextColor(),
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
              CardColumn(
                header: MyStrings.winingAmount,
                body: "${trade.winAmount}",
                alignmentEnd: true,
                bodyTextStyle: regularDefault.copyWith(color: MyUtils.getBinaryTradeStatusColor(trade.winStatus ?? "0")),
              ),
            ],
          ),
          const SizedBox(height: Dimensions.space8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardColumn(
                header: MyStrings.status,
                body: "",
                space: 5,
                bodyWidget: tradeStatus(trade.winStatus ?? '0'),
              ),
              CardColumn(
                header: MyStrings.winingStatus,
                body: "",
                space: 5,
                bodyWidget: tradeWinStatus(trade.winStatus ?? '0'),
                alignmentEnd: true,
              ),
            ],
          ),
          const SizedBox(height: Dimensions.space8),
          Row(
            children: [
              CardColumn(header: MyStrings.tradeDate, body: trade.tradeEndedAt ?? ""),
            ],
          )
        ],
      ),
    );
  }

  Widget tradeStatus(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: 2),
      decoration: BoxDecoration(
        color: status == "0" ? MyColor.greenSuccessColor.withValues(alpha: 0.1) : MyColor.redCancelTextColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status == "0" ? MyStrings.running : MyStrings.closed,
        style: regularDefault.copyWith(color: status == "0" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
      ),
    );
  }

  Widget tradeWinStatus(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: 2),
      decoration: BoxDecoration(color: MyUtils.getBinaryTradeStatusColor(status).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
      child: Text(
        MyUtils.getBinaryTradeStatus(status).tr,
        style: regularDefault.copyWith(color: MyUtils.getBinaryTradeStatusColor(status)),
      ),
    );
  }
}
