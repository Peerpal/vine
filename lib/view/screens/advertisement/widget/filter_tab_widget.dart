import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/app_status.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/all_advertisement_controller.dart';

class FilterTabWidget extends StatelessWidget {
  const FilterTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllAdvertisementController>(builder: (controller) {
      return DefaultTabController(
        length: 2, // Number of tabs
        initialIndex: 0, // Default tab index (second tab in this case)
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:15),
              child: Container(
                // width: context.width/2.2,
                height: 60,
                padding: const EdgeInsets.all(Dimensions.space7),
                decoration: BoxDecoration(
                  color: MyColor.getScreenBgSecondaryColor(),
                  borderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                ),
                child: TabBar(
                  physics: const NeverScrollableScrollPhysics(),
                  splashBorderRadius: BorderRadius.circular(Dimensions.cardRadius1),
                  dividerColor: Colors.transparent,
                  indicator: BoxDecoration(
                    color: MyColor.getPrimaryColor(),
                    borderRadius: const BorderRadiusDirectional.all(
                      Radius.circular(Dimensions.cardRadius2),
                    ),
                  ),
              
                  labelColor: MyColor.colorWhite,
                  labelStyle: regularLarge.copyWith(color: MyColor.colorWhite, fontSize: Dimensions.fontLarge),
              
                  //Unselected
                  unselectedLabelColor: MyColor.getSecondaryTextColor(),
                  unselectedLabelStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge),
                  onTap: (value) {
                    if (value == 0) {
                      controller.changeAdsType(AppStatus.P2P_AD_TYPE_BUY);
                    }
                    if (value == 1) {
                      controller.changeAdsType(AppStatus.P2P_AD_TYPE_SELL);
                    }
                  },
                  padding: EdgeInsets.zero,
              
                  tabs: [
                    Tab(
                      text: MyStrings.buy.tr,
                    ),
                    Tab(
                      text: MyStrings.sell.tr,
                    ),
                  ],
                ),
              ),
            ),
          
          ],
        ),
      );
    });
  }
}
