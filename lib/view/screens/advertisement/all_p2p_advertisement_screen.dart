import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/all_advertisement_controller.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/bottom-sheet/custom_bottom_sheet_plus.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';
import 'package:vinance/view/screens/advertisement/widget/all_ads_filter_bottom_sheet.dart';
import 'package:vinance/view/screens/advertisement/widget/filter_tab_widget.dart';
import 'package:vinance/view/screens/advertisement/widget/p2p_ads.dart';

class AllP2PAdvertisementScreen extends StatefulWidget {
  const AllP2PAdvertisementScreen({super.key});

  @override
  State<AllP2PAdvertisementScreen> createState() => _AllP2PAdvertisementScreenState();
}

class _AllP2PAdvertisementScreenState extends State<AllP2PAdvertisementScreen> {
  @override
  void initState() {
    Get.put(AdvertisementRepo());
    final controller = Get.put(AllAdvertisementController());
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.initialData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.p2pTrade.tr.toUpperCase(),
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
                    CustomBottomSheetPlus(isNeedPadding: false, bgColor: MyColor.transparentColor, child: const AllAdsFilterBottomSheet()).show(context);
                  },
                  icon: Icon(Icons.filter_alt, color: MyColor.getAppBarContentColor()),
                ),
              ),
            ),
          ),
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<AllAdvertisementController>(
        builder: (controller) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: Dimensions.space10),
              const FilterTabWidget(),
              const SizedBox(height: Dimensions.space10),
              Expanded(
                child: controller.isLoading
                    ? const HistoryListDataShimmer(length: 10)
                    : controller.advertisements.isEmpty && !controller.isLoading
                        ? SizedBox(height: context.height, width: context.width, child: const NoDataWidget())
                        : RefreshIndicator(
                          color: MyColor.getPrimaryColor(),
                          onRefresh: () async{
                            controller.changeAdsType(controller.selectedType);
                          },
                          child: ListView.builder(
                              shrinkWrap: true,
                              physics: const ClampingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                              padding: EdgeInsetsDirectional.only(start: Dimensions.space15,end: Dimensions.space15, bottom: Dimensions.space100 ),
                              itemCount: controller.advertisements.length,
                              itemBuilder: (context, index) {
                                final ads = controller.advertisements[index];
                                return GestureDetector(
                                  onTap: () {
                                    printx(ads.id);
                                    printx(ads.type);
                                    if (controller.repo.apiClient.getUserID() == ads.userId) {
                                      CustomSnackBar.error(errorList: [MyStrings.youCanTradeSelfAds]);
                                    } else {
                                      Get.toNamed(RouteHelper.p2pRequestScreen, arguments: [ads.id, ads.type]);
                                    }
                                  },
                                  child: P2pAdsDetails(ads: ads),
                                );
                              },
                            ),
                        ),
              ),
            ],
          );
        },
      ),
    );
  }
}
