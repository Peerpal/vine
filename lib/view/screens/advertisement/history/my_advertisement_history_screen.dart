import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/advertisement_history_controller.dart';
import 'package:vinance/data/controller/common/theme_controller.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/bottom-sheet/custom_bottom_sheet_plus.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/screens/advertisement/history/widget/advertisement_card.dart';
import 'package:vinance/view/screens/advertisement/history/widget/advertisement_history_bottom_sheet.dart';

class MyAdvertisementHistoryScreen extends StatefulWidget {
  const MyAdvertisementHistoryScreen({super.key});

  @override
  State<MyAdvertisementHistoryScreen> createState() => _MyAdvertisementHistoryScreenState();
}

class _MyAdvertisementHistoryScreenState extends State<MyAdvertisementHistoryScreen> {
  final ScrollController scrollController = ScrollController();

  fetchData() {
    Get.find<AdvertisementHistoryController>().getAdvertisementHistory();
  }

  void scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (Get.find<AdvertisementHistoryController>().hasNext()) {
        fetchData();
      }
    }
  }

  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(AdvertisementRepo());
    final controller = Get.put(AdvertisementHistoryController(repo: Get.find()));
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
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return Scaffold(
          backgroundColor: MyColor.getScreenBgColor(),
          appBar: AppMainAppBar(
            isTitleCenter: true,
            isProfileCompleted: true,
            title: MyStrings.myAds.tr,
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
                        Get.toNamed(RouteHelper.addAdvertisementScreen)?.then((value) {
                          if (value != null) {
                            Get.find<AdvertisementHistoryController>().initialData();
                          }
                        });
                      },
                      icon: Icon(Icons.add, color: MyColor.getAppBarContentColor()),
                    ),
                  ),
                ),
              ),
              horizontalSpace(Dimensions.space10),
            ],
          ),
          body: GetBuilder<AdvertisementHistoryController>(
            builder: (controller) {
              return RefreshIndicator(
                onRefresh: () async {
                  controller.initialData();
                },
                color: MyColor.primaryColor,
                child: Padding(
                  padding: Dimensions.screenPaddingHV,
                  child: controller.isLoading
                      ? const HistoryListDataShimmer(length: 10)
                      : controller.advertisements.isEmpty && !controller.isLoading
                          ? SizedBox(
                              height: context.height,
                              width: context.width,
                              child: const NoDataWidget(
                                text: MyStrings.youDoNotHaveAnyAds,
                                showButton: true,
                              ))
                          : ListView.separated(
                              controller: scrollController,
                              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                              itemCount: controller.advertisements.length + 1,
                              separatorBuilder: (context, index) => const SizedBox(height: Dimensions.space20),
                              itemBuilder: (context, index) {
                                if (controller.advertisements.length == index) {
                                  return controller.hasNext() ? const CustomLoader(isPagination: true) : const SizedBox();
                                }
                                final ad = controller.advertisements[index];
                                return GestureDetector(
                                  onTap: () {
                                    CustomBottomSheetPlus(isNeedPadding: false, bgColor: MyColor.transparentColor, child: AdvertisementHistoryBottomSheet(ads: ad)).show(context);
                                  },
                                  child: AdvertisementCard(ads: ad),
                                );
                              },
                            ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
