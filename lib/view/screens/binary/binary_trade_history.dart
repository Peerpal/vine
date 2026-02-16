import 'package:flutter/material.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/binary/binary_chart_controller.dart';
import 'package:vinance/data/repo/binary/binary_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/screens/binary/widget/binary_trade_card.dart';

class BinaryTradeHistory extends StatefulWidget {
  const BinaryTradeHistory({super.key});

  @override
  State<BinaryTradeHistory> createState() => _BinaryTradeHistoryState();
}

class _BinaryTradeHistoryState extends State<BinaryTradeHistory> {
  final ScrollController scrollController = ScrollController();

  fetchData() {
    Get.find<BinaryTradeController>().getHistoryData();
  }

  void scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (Get.find<BinaryTradeController>().hasNext()) {
        fetchData();
      }
    }
  }

  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(BinaryRepo());
    final controller = Get.put(BinaryTradeController());
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((time) {
      controller.getHistoryData();
      scrollController.addListener(scrollListener);
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.binaryTradeHistory.tr,
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
        actions: [
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<BinaryTradeController>(
        builder: (controller) {
          return Padding(
            padding: Dimensions.screenPaddingHV,
            child: controller.isLoading
                ? const HistoryListDataShimmer(length: 10)
                : controller.isLoading == false && controller.allTrades.isEmpty
                    ? const NoDataWidget()
                    : ListView.builder(
                        controller: scrollController,
                        itemCount: controller.allTrades.length + 1,
                        itemBuilder: (context, index) {
                          if (controller.allTrades.length == index) {
                            return controller.hasNext() ? const CustomLoader(isPagination: true) : const SizedBox();
                          }
                          final trade = controller.allTrades[index];
                          return BInaryTradeCard(trade: trade);
                        },
                      ),
          );
        },
      ),
    );
  }
}
