import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/advertisement_controller.dart';
import 'package:vinance/data/repo/advertisement/advertisement_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/screens/advertisement/advertisement/widget/ads_details.dart';
import 'package:vinance/view/screens/advertisement/advertisement/widget/assets_components.dart';
import 'package:vinance/view/screens/advertisement/advertisement/widget/payment_components.dart';

class AddAdvertisementScreen extends StatefulWidget {
  const AddAdvertisementScreen({super.key});

  @override
  State<AddAdvertisementScreen> createState() => _AddAdvertisementScreenState();
}

class _AddAdvertisementScreenState extends State<AddAdvertisementScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;


  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _changeTab(int index) {
    setState(() {
      _tabController.index = index;
    });
  }

  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(AdvertisementRepo());
    final controller = Get.put(AdvertisementController(repo: Get.find()));
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await controller.initialValue(id: Get.arguments);
      if (controller.selectedType == 2) {
        _changeTab(1);
      }
    });
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdvertisementController>(builder: (controller) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          if (controller.currentStep == 0) {
            Get.back();
          } else {
            controller.changeStep(controller.currentStep == 1 ? 0 : 1);
          }
        },
        child: Scaffold(
          backgroundColor: MyColor.getScreenBgColor(),
          appBar: AppMainAppBar(
            isTitleCenter: true,
            isProfileCompleted: true,
            title: MyStrings.advertisement,
            bgColor: MyColor.transparentColor,
            titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
            leadingWidgetOnTap: () {
              if (controller.currentStep == 0) {
                Get.back();
              } else {
                controller.changeStep(controller.currentStep == 1 ? 0 : 1);
              }
            },
            actions: [
              horizontalSpace(Dimensions.space10),
            ],
          ),
          body: SingleChildScrollView(
            padding: Dimensions.screenPaddingHV,
            child: controller.isLoading
                ? const CustomLoader(isFullScreen: true)
                : Column(
                    children: [
                      IgnorePointer(
                        ignoring: ((Get.arguments ?? "") != "") || (controller.currentStep == 1 || controller.currentStep == 2),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10),
                          padding: const EdgeInsets.all(Dimensions.space8),
                          decoration: BoxDecoration(
                            color: MyColor.getScreenBgSecondaryColor(),
                            borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            splashBorderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                            dividerColor: Colors.transparent,
                            indicator: BoxDecoration(color: MyColor.getPrimaryColor(), borderRadius: const BorderRadiusDirectional.all(Radius.circular(Dimensions.cardRadius2))),
                            labelColor: MyColor.colorWhite,
                            labelStyle: regularLarge.copyWith(color: MyColor.colorWhite, fontSize: Dimensions.fontLarge),
                            //Unselected
                            unselectedLabelColor: MyColor.getSecondaryTextColor(),
                            unselectedLabelStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge),
                            onTap: (value) {
                              printx("$value");
                              // controller.changeIndex(value);
                              controller.changeSelectedType(value + 1);
                            },

                            padding: EdgeInsets.zero,
                            tabs: [
                              Tab(text: MyStrings.buy.tr),
                              Tab(text: MyStrings.sell.tr),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: Dimensions.space10),

                      //step:1
                      // Container(
                      //   decoration: BoxDecoration(color: MyColor.getScreenBgColor()),
                      //   padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //     children: [
                      //       Expanded(
                      //         child: InkWell(
                      //           onTap: () => controller.changeSelectedType(1),
                      //           child: Container(
                      //             padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
                      //             decoration: BoxDecoration(
                      //               borderRadius: BorderRadius.circular(Dimensions.space10),
                      //               color: controller.selectedType == 1 ? MyColor.getPrimaryColor() : MyColor.transparentColor,
                      //               border: controller.selectedType != 1 ? Border.all(color: MyColor.getPrimaryTextColor(), width: .5) : null,
                      //             ),
                      //             child: Center(child: Text(MyStrings.buy.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(width: Dimensions.space15),
                      //       Expanded(
                      //         child: InkWell(
                      //           onTap: () => controller.changeSelectedType(2),
                      //           child: Container(
                      //             padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
                      //             decoration: BoxDecoration(
                      //               borderRadius: BorderRadius.circular(Dimensions.space10),
                      //               color: controller.selectedType == 2 ? MyColor.getPrimaryColor() : MyColor.transparentColor,
                      //               border: controller.selectedType != 2 ? Border.all(color: MyColor.getPrimaryTextColor(), width: .5) : null,
                      //             ),
                      //             child: Center(child: Text(MyStrings.sell.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor()))),
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      //step:2
                      Builder(
                        builder: (context) {
                          if (controller.currentStep == 0) {
                            return const AssetsComponents();
                          } else if (controller.currentStep == 1) {
                            return const PaymentComponents();
                          }
                          return const AdsDetails();
                        },
                      ),
                    ],
                  ),
          ),
        ),
      );
    });
  }
}
