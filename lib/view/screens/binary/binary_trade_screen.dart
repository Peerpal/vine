import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_icons.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:vinance/data/controller/binary/binary_chart_controller.dart';
import 'package:vinance/data/repo/binary/binary_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/bottom-sheet/custom_bottom_sheet_plus.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/image/my_network_image_widget.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/home_page_market_list_data_shimmer.dart';
import 'package:vinance/view/components/timer/otp_timer.dart';
import 'package:vinance/view/screens/binary/widget/bainary_trading_view_iframe.dart';
import 'package:vinance/view/screens/binary/widget/binary_pair_coin_bottom_sheet.dart';
import 'package:vinance/view/screens/binary/widget/binary_trade_card.dart';
import 'package:vinance/view/screens/binary/widget/binary_trade_game_bottom_sheet.dart';

class BinaryTradeScreen extends StatefulWidget {
  const BinaryTradeScreen({super.key});

  @override
  State<BinaryTradeScreen> createState() => _BinaryTradeScreenState();
}

class _BinaryTradeScreenState extends State<BinaryTradeScreen> with SingleTickerProviderStateMixin {
  final ScrollController scrollController = ScrollController();
  TabController? binaryTradeTabsController;
  int currentTradePageIndex = 0;
  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(BinaryRepo());
    final controller = Get.put(BinaryTradeController());

    super.initState();
    binaryTradeTabsController = TabController(initialIndex: 0, length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((time) async {
      await controller.initialData();
    });
  }

  changeTabTradeIndex(int value) {
    currentTradePageIndex = value;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BinaryTradeController>(builder: (controller) {
      return Scaffold(
        backgroundColor: MyColor.getScreenBgColor(),
        appBar: AppMainAppBar(
          isTitleCenter: true,
          isProfileCompleted: true,
          title: MyStrings.binaryTrade.tr,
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
                      CustomBottomSheetPlus(
                        isNeedPadding: false,
                        bgColor: MyColor.transparentColor,
                        child: const BinaryGameBottomSheet(),
                      ).show(context);
                    },
                    icon: Icon(Icons.bar_chart_rounded, color: MyColor.getAppBarContentColor()),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: Dimensions.space15),
              child: Ink(
                decoration: ShapeDecoration(color: MyColor.getAppBarBackgroundColor(), shape: const CircleBorder()),
                child: FittedBox(
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      // open coin pairs bottom sheet
                      CustomBottomSheetPlus(
                        isNeedPadding: false,
                        bgColor: MyColor.transparentColor,
                        child: const BinaryPairCoinBottomSheet(),
                        // child: Container(color: Colors.red,height: 200,),
                      ).show(context);
                    },
                    icon: Icon(Icons.add, color: MyColor.getAppBarContentColor()),
                  ),
                ),
              ),
            ),
            horizontalSpace(Dimensions.space10),
          ],
        ),
        body: controller.isLoading
            ? const CustomLoader()
            : RefreshIndicator(
                backgroundColor: MyColor.primaryColor,
                color: MyColor.colorWhite,
                onRefresh: () async {
                  controller.getBinaryData(shouldLoading: false);
                },
                child: CustomScrollView(
                  controller: scrollController,
                  physics: const ClampingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  slivers: [
                    SliverToBoxAdapter(
                      child: SafeArea(
                        child: controller.isLoading
                            ? const CustomLoader()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(color: MyColor.getPrimaryColor(), borderRadius: BorderRadius.circular(Dimensions.space10)),
                                        padding: const EdgeInsets.all(Dimensions.space10),
                                        margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Stack(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsetsDirectional.only(start: Dimensions.space25),
                                                  child: Container(
                                                    decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                                    child: MyNetworkImageWidget(
                                                      imageUrl: controller.activeCoin.market?.currency?.imageUrl ?? '',
                                                      width: Dimensions.space40,
                                                      height: Dimensions.space40,
                                                      radius: Dimensions.radiusMax,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  decoration: BoxDecoration(color: MyColor.getScreenBgColor(), borderRadius: BorderRadius.circular(Dimensions.radiusMax)),
                                                  child: MyNetworkImageWidget(
                                                    imageUrl: controller.activeCoin.coin?.imageUrl ?? '',
                                                    width: Dimensions.space40,
                                                    height: Dimensions.space40,
                                                    radius: Dimensions.radiusMax,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            horizontalSpace(Dimensions.space10),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "${controller.activeCoin.coin?.symbol ?? ''}/${controller.activeCoin.market?.currency?.symbol ?? ''}",
                                                  style: semiBoldLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                                                ),
                                                Text(
                                                  controller.activeCoin.market?.currency?.symbol ?? '',
                                                  style: regularSmall.copyWith(color: MyColor.getPrimaryTextColor()),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      //
                                      if (controller.runningTrades.isNotEmpty && controller.isTimerShow) ...[
                                        GestureDetector(
                                          onTap: () {
                                            Future.delayed(const Duration(milliseconds: 1000), () {
                                              controller.completeOrder();
                                            });
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: MyColor.getScreenBgSecondaryColor(),
                                              borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                                            ),
                                            margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                                            padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
                                            child: CountDownTimer(
                                              onTimeComplete: () {
                                                Future.delayed(const Duration(milliseconds: 1000), () {
                                                    controller.completeOrder();
                                                });
                                              },
                                              duration: MyUtils.calculateDurationFromCreated(controller.runningTrades.first.createdAt ?? "", controller.runningTrades.first.duration ?? "", forceAddSeconds: 5),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  //chart
                                  if (controller.isLoading == false && controller.activeCoin.id != -1) ...[
                                    Container(
                                      height: (MediaQuery.of(context).size.height / 2.5),
                                      margin: const EdgeInsetsDirectional.symmetric(
                                        horizontal: Dimensions.space10,
                                        vertical: Dimensions.space15,
                                      ),
                                      child: !controller.isChartShow
                                          ? const CustomLoader()
                                          : Stack(
                                              children: [
                                                BinaryTreadingViewFrameWidget(
                                                  symbolName: "${controller.activeCoin.listedMarketName}:${controller.activeCoin.symbol?.replaceAll("_", "")}",
                                                ),
                                                IgnorePointer(
                                                  child: controller.direction == "-1"
                                                      ? const SizedBox.shrink()
                                                      : Container(
                                                          margin: const EdgeInsetsDirectional.only(
                                                            // top: controller.direction == "lower" ? context.width * 0.2 : 0,
                                                            // bottom: controller.direction == "higher" ? context.width * 0.1 : 0,
                                                            top: Dimensions.space10,
                                                            bottom: Dimensions.space40,
                                                            start: Dimensions.space10,
                                                            end: Dimensions.space10,
                                                          ),
                                                          color: controller.direction == "lower" ? MyColor.redCancelTextColor.withValues(alpha: 0.1) : MyColor.greenSuccessColor.withValues(alpha: 0.1),
                                                          child: Center(
                                                            child: Icon(controller.direction == "lower" ? Icons.arrow_downward : Icons.arrow_upward, color: controller.direction == "lower" ? MyColor.redCancelTextColor : MyColor.greenSuccessColor),
                                                          ),
                                                        ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ],
                                ],
                              ),
                      ),
                    ),

                    //Tabs
                    SliverStickyHeader(
                      header: Theme(
                        data: ThemeData(),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Column(
                              children: [
                                Container(
                                  color: MyColor.getScreenBgColor(),
                                  child: TabBar(
                                    physics: const NeverScrollableScrollPhysics(),
                                    controller: binaryTradeTabsController,
                                    splashBorderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                                    dividerColor: MyColor.getBorderColor(),
                                    indicator: null,
                                    indicatorColor: MyColor.getPrimaryColor(),

                                    indicatorSize: TabBarIndicatorSize.label,
                                    labelColor: MyColor.getPrimaryTextColor(),
                                    labelStyle: semiBoldDefault.copyWith(fontSize: Dimensions.fontLarge),
                                    tabAlignment: TabAlignment.start,

                                    //Unselected
                                    unselectedLabelColor: MyColor.getSecondaryTextColor(),
                                    unselectedLabelStyle: semiBoldDefault.copyWith(fontSize: Dimensions.fontLarge),
                                    onTap: (value) => changeTabTradeIndex(value),
                                    padding: EdgeInsets.zero,
                                    isScrollable: true,
                                    tabs: [
                                      Tab(
                                        text: MyStrings.running.tr,
                                      ),
                                      Tab(
                                        text: MyStrings.closed.tr,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            //Button
                            PositionedDirectional(
                              top: -10,
                              end: 0,
                              child: PopupMenuButton(
                                color: MyColor.getScreenBgSecondaryColor(),
                                offset: const Offset(-10, 60),
                                onSelected: (value) {
                                  if (controller.checkUserIsLoggedInOrNot()) {
                                    if (value == 0) {
                                      controller.resetNGotoHistory();
                                    }
                                  } else {
                                    Get.toNamed(RouteHelper.authenticationScreen);
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 0,
                                    child: Text(
                                      MyStrings.binaryTradeHistory.tr,
                                      style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                                    ),
                                  ),
                                  // PopupMenuItem(
                                  //   value: 1,
                                  //   child: Text(
                                  //     MyStrings.orderHistory.tr,
                                  //     style: regularLarge.copyWith(color: MyColor.getPrimaryTextColor()),
                                  //   ),
                                  // ),
                                ],
                                tooltip: MyStrings.history.tr,
                                icon: Padding(
                                  padding: const EdgeInsetsDirectional.only(),
                                  child: Ink(
                                    decoration: ShapeDecoration(
                                      color: MyColor.getAppBarBackgroundColor(),
                                      shape: const CircleBorder(),
                                    ),
                                    child: FittedBox(
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: null,
                                        icon: MyLocalImageWidget(
                                          imagePath: MyIcons.historyIcon,
                                          imageOverlayColor: MyColor.getSecondaryTextColor(),
                                          width: Dimensions.space25,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sliver: (controller.isLoading || controller.isSubmitLoading)
                          ? const SliverToBoxAdapter(child: HomePageMarketListDataShimmer())
                          : (currentTradePageIndex == 0 && controller.runningTrades.isEmpty) || (currentTradePageIndex == 1 && controller.closedTrades.isEmpty)
                              ? SliverToBoxAdapter(
                                  child: Center(
                                    child: NoDataWidget(
                                      text: MyStrings.noTradeHistoryFound.tr,
                                    ),
                                  ),
                                )
                              : SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (BuildContext context, int index) {
                                      if (currentTradePageIndex == 0) {
                                        // Render running trades
                                        final trade = controller.runningTrades[index];
                                        return BInaryTradeCard(trade: trade);
                                      } else {
                                        // Render closed trades
                                        final trade = controller.closedTrades[index];
                                        printx(trade.winStatus);
                                        return BInaryTradeCard(trade: trade);
                                      }
                                    },
                                    childCount: currentTradePageIndex == 0 ? controller.runningTrades.length : controller.closedTrades.length,
                                  ),
                                ),
                    ),
                  ],
                ),
              ),
      );
    });
  }
}
