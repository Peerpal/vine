import 'package:flutter/material.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/p2p/p2p_history_controller.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/screens/p2p/section/running_trade_list_section.dart';

class P2POrdersHistoryScreen extends StatefulWidget {
  const P2POrdersHistoryScreen({super.key});

  @override
  State<P2POrdersHistoryScreen> createState() => _P2POrdersHistoryScreenState();
}

class _P2POrdersHistoryScreenState extends State<P2POrdersHistoryScreen> {
  final ScrollController scrollController = ScrollController();

  fetchData() {
    Get.find<P2pHistoryController>().paginationData();
  }

  void scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (Get.find<P2pHistoryController>().hasNext()) {
        fetchData();
      }
    }
  }

  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(P2pRepo());
    final controller = Get.put(P2pHistoryController());
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.initialData();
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
        title: MyStrings.orderHistory.tr,
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
      ),
      body: GetBuilder<P2pHistoryController>(
        builder: (controller) {
          return RefreshIndicator(
            onRefresh: () async {
              controller.initialData();
            },
            color: MyColor.primaryColor,
            child: Column(
              children: [
                verticalSpace(Dimensions.space10),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: Dimensions.space15),
                        padding: const EdgeInsets.all(Dimensions.space8),
                        decoration: BoxDecoration(
                          color: MyColor.getScreenBgSecondaryColor(),
                          borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                        ),
                        child: DefaultTabController(
                          length: 2,
                          child: TabBar(
                            splashBorderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                            dividerColor: Colors.transparent,
                            indicator: BoxDecoration(color: MyColor.getPrimaryColor(), borderRadius: const BorderRadiusDirectional.all(Radius.circular(Dimensions.cardRadius2))),
                            labelColor: MyColor.colorWhite,
                            labelStyle: regularLarge.copyWith(color: MyColor.colorWhite, fontSize: Dimensions.fontLarge),
                            //Unselected
                            unselectedLabelColor: MyColor.getSecondaryTextColor(),
                            unselectedLabelStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge),
                            onTap: (value) {
                              controller.changeIndex(value);
                            },

                            padding: EdgeInsets.zero,
                            tabs: [
                              Tab(text: MyStrings.runningTrade.tr),
                              Tab(text: MyStrings.completeTrade.tr),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: Dimensions.space10),
                      Expanded(
                        child: controller.isLoading
                            ? const Padding(padding: Dimensions.defaultPaddingHV, child: HistoryListDataShimmer(length: 10))
                            : controller.tradeList.isEmpty && !controller.isLoading
                                ? SizedBox(height: context.height, width: context.width, child: const NoDataWidget())
                                : RunningTradeListSection(controller: controller),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
