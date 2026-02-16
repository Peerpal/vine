import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';

class TradeStatus extends StatelessWidget {
  final String status;

  const TradeStatus({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space8, vertical: Dimensions.space2),
      decoration: BoxDecoration(
        color: MyUtils.getTradeStatusColor(status).withValues(alpha:  0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        MyUtils.getTradeStatus(status),
        style: regularDefault.copyWith(color: MyUtils.getTradeStatusColor(status)),
      ),
    );
  }
}
