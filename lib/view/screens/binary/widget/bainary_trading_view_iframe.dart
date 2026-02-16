import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/view/screens/trade_page/widgets/trading_view_html_data_code.dart';

import '../../../components/webview/webview_widget.dart';

class BinaryTreadingViewFrameWidget extends StatefulWidget {
  final String symbolName;
  const BinaryTreadingViewFrameWidget({super.key, required this.symbolName});

  @override
  State<BinaryTreadingViewFrameWidget> createState() => _BinaryTreadingViewFrameWidgetState();
}

class _BinaryTreadingViewFrameWidgetState extends State<BinaryTreadingViewFrameWidget> {
  @override
  Widget build(BuildContext context) {
    return MyWebViewWidget(
      url: '',
      fromHtml: true,
      rawHtmlCode: TradingViewHtmlDataCode.binaryTradeChart(
        widget.symbolName,
        themeDark: Get.isDarkMode,
        height: (MediaQuery.of(context).size.height /2.5).toInt(),
      ),
    );
  }
}
