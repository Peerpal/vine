// ignore_for_file: prefer_is_empty

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:vinance/core/helper/date_converter.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_images.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/p2p/p2p_my_profile_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/repo/p2p/p2p_repo.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/image/my_local_image_widget.dart';
import 'package:vinance/view/components/image/my_network_image_widget.dart';
import 'package:vinance/view/components/shimmer/profile_info_card_loader_shimmer.dart';
import 'package:vinance/view/components/will_pop_widget.dart';
import 'package:vinance/view/screens/p2p/widget/user_ads_info.dart';
import 'package:vinance/view/screens/p2p/widget/user_profile_header_info.dart';
import 'package:vinance/view/screens/p2p/widget/user_tarde_counter_info.dart';

class P2PUserProfileScreen extends StatefulWidget {
  const P2PUserProfileScreen({super.key, required this.userId});
  final String? userId;

  @override
  State<P2PUserProfileScreen> createState() => _P2PUserProfileScreenState();
}

class _P2PUserProfileScreenState extends State<P2PUserProfileScreen> with SingleTickerProviderStateMixin {
  final ScrollController scrollController = ScrollController();
  TabController? p2pProfileTradeController;
  @override
  void initState() {
    Get.put(P2pRepo());
    final controller = Get.put(P2pMyProfileController());
    super.initState();
    p2pProfileTradeController = TabController(initialIndex: 0, length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.loadProfileDetails(shouldLoading: true, userProfileID: widget.userId).then((v) {});
    });
  }

  int currentTradePageIndex = 0;
  changeTabTradeIndex(int value) {
    currentTradePageIndex = value;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: "",
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
      ),
      body: GetBuilder<P2pMyProfileController>(
        builder: (controller) {
          return RefreshIndicator(
            color: MyColor.colorWhite,
            backgroundColor: MyColor.primaryColor,
            onRefresh: () async {
              controller.loadProfileDetails(shouldLoading: true, userProfileID: widget.userId).then((v) {});
            },
            child: controller.isLoading
                ? const ProfileInfoCardLoaderShimmer()
                : CustomScrollView(
                    controller: scrollController,
                    physics: const ClampingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                          child: Column(
                            children: [
                              UserInfoHeaderInfo(
                                user: controller.p2pAdvertiserProfileData.advertiser,
                              ),
                              verticalSpace(Dimensions.space10)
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
                                      controller: p2pProfileTradeController,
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
                                          text: MyStrings.info.tr,
                                        ),
                                        Tab(
                                          text: "${MyStrings.ads.tr}(${(controller.p2pAdvertiserProfileData.ads?.activeAd)})",
                                        ),
                                        Tab(
                                          text: "${MyStrings.feedback.tr}(${(controller.p2pAdvertiserProfileData.tradeFeedbacks?.length ?? 0)})",
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        sliver: currentTradePageIndex == 0
                            ? SliverToBoxAdapter(
                                child: Column(
                                  children: [
                                    verticalSpace(Dimensions.space17),
                                    UserTradeCounterInfo(
                                      controller: controller,
                                      widgets: controller.p2pAdvertiserProfileData.widget,
                                      feedBack: controller.p2pAdvertiserProfileData.feedback,
                                    ),
                                  ],
                                ),
                              )
                            : currentTradePageIndex == 1
                                ? // Entire content wrapped in a single SliverToBoxAdapter
                                SliverToBoxAdapter(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (controller.p2pAdvertiserProfileData.ads?.buy?.length != 0) ...[
                                          // Header for Buy list
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space10),
                                            child: Text(
                                              MyStrings.buyFromThisUSer.tr,
                                              style: regularExtraLarge.copyWith(color: MyColor.getContentTextColor()),
                                            ),
                                          ),
                                        ],
                                        // Buy list
                                        for (int i = 0; i < (controller.p2pAdvertiserProfileData.ads?.buy?.length ?? 0); i++) ...[
                                          UserAdsInfo(
                                            advertisementModel: controller.p2pAdvertiserProfileData.ads?.buy?[i] ?? AdvertisementModel(),
                                            controller: controller,
                                          ),
                                        ],
                                        // Header for Sell list
                                        if (controller.p2pAdvertiserProfileData.ads?.sell?.length != 0) ...[
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15, vertical: Dimensions.space10),
                                            child: Text(
                                              MyStrings.sellToThisUSer.tr,
                                              style: regularExtraLarge.copyWith(color: MyColor.getContentTextColor()),
                                            ),
                                          ),
                                        ],
                                        // Sell list
                                        for (int i = 0; i < (controller.p2pAdvertiserProfileData.ads?.sell?.length ?? 0); i++) ...[
                                          UserAdsInfo(
                                            advertisementModel: controller.p2pAdvertiserProfileData.ads?.sell?[i] ?? AdvertisementModel(),
                                            controller: controller,
                                          ),
                                        ],
                                      ],
                                    ),
                                  )
                                : SliverList(
                                    delegate: SliverChildBuilderDelegate(
                                      (BuildContext context, int index) {
                                        // Render running trades
                                        final feedBack = controller.p2pAdvertiserProfileData.tradeFeedbacks?[index] ?? TradeFeedback();
                                        return Container(
                                          padding: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color: MyColor.getBorderColor(),
                                                width: 1,
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.only(top: Dimensions.space5),
                                                          child: SizedBox(
                                                            width: Dimensions.space20,
                                                            height: Dimensions.space20,
                                                            child: CircleAvatar(
                                                              backgroundColor: MyColor.getScreenBgSecondaryColor(),
                                                              radius: Dimensions.space30,
                                                              child: (feedBack.feedbackProvider?.getUserImage() == "")
                                                                  ? const MyLocalImageWidget(
                                                                      imagePath: MyImages.noProfileImage,
                                                                      boxFit: BoxFit.cover,
                                                                      height: Dimensions.space30,
                                                                      width: Dimensions.space30,
                                                                    )
                                                                  : MyNetworkImageWidget(
                                                                      imageUrl: feedBack.feedbackProvider?.getUserImage() ?? "",
                                                                      boxFit: BoxFit.cover,
                                                                      height: Dimensions.space30,
                                                                      width: Dimensions.space30,
                                                                    ),
                                                            ),
                                                          ),
                                                        ),
                                                        horizontalSpace(Dimensions.space8),
                                                        Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Text(feedBack.comment ?? "", style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
                                                            Row(
                                                              children: [
                                                                Icon(
                                                                  Icons.schedule_rounded,
                                                                  size: Dimensions.space15,
                                                                  color: MyColor.getTextFieldDisableBorder(),
                                                                ),
                                                                horizontalSpace(Dimensions.space3),
                                                                Text(
                                                                  DateConverter.convertIsoToString(feedBack.createdAt ?? ""),
                                                                  style: regularDefault.copyWith(color: MyColor.getTextFieldDisableBorder()),
                                                                ),
                                                              ],
                                                            ),
                                                            verticalSpace(Dimensions.space10),
                                                            Text(feedBack.comment ?? "", style: regularLarge.copyWith(color: MyColor.getLabelTextColor())),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  //THumb icon
                                                  Icon(
                                                    feedBack.type == "1" ? Icons.thumb_up_outlined : Icons.thumb_down_outlined,
                                                    color: feedBack.type == "1" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor,
                                                  ),
                                                ],
                                              ),
                                              verticalSpace(Dimensions.space10),
                                            ],
                                          ),
                                        );
                                      },
                                      childCount: controller.p2pAdvertiserProfileData.tradeFeedbacks?.length ?? 0,
                                    ),
                                  ),
                      ),
                    ],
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
        Expanded(child: Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
        Expanded(
          child: Text(
            subtitle,
            style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor()),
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
