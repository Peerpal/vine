import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/my_icons.dart';

import '../../../../../../core/route/route.dart';
import '../../../../../../core/utils/dimensions.dart';
import '../../../../../../core/utils/my_color.dart';
import '../../../../../../core/utils/my_strings.dart';
import '../../../../../../core/utils/style.dart';
import '../../../../../components/app-bar/app_main_appbar.dart';
import '../../../../../components/divider/custom_divider.dart';
import '../../../../../components/divider/custom_spacer.dart';
import '../../../../../components/text/header_text.dart';
import '../widgets/menu_row_widget.dart';

class P2POptionsScreen extends StatefulWidget {
  const P2POptionsScreen({super.key});

  @override
  State<P2POptionsScreen> createState() => _P2POptionsScreenState();
}

class _P2POptionsScreenState extends State<P2POptionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.p2pTrade.tr,
        bgColor: MyColor.transparentColor,
        titleStyle: regularLarge.copyWith(fontSize: Dimensions.fontLarge, color: MyColor.getPrimaryTextColor()),
        actions: [
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: SingleChildScrollView(
        padding: Dimensions.screenPaddingHV,
        physics: const BouncingScrollPhysics(),
        child: SizedBox(
          width: double.infinity,
          // color: Colors.orange,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Details Section

              verticalSpace(Dimensions.space20),
              HeaderText(text: MyStrings.p2pTrade.tr.toUpperCase(), textStyle: regularLarge.copyWith(color: MyColor.getSecondaryTextColor(isReverse: true))),
              const SizedBox(height: Dimensions.space10),

              Container(
                padding: const EdgeInsets.all(Dimensions.space15),
                decoration: BoxDecoration(
                  color: MyColor.getScreenBgSecondaryColor(),
                  borderRadius: BorderRadius.circular(Dimensions.space12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    MenuRowWidget(
                      image: MyIcons.advertisement,
                      label: MyStrings.manageAdvertisement,
                      onPressed: () {
                        Get.toNamed(RouteHelper.myAdvertisementHistoryScreen);
                      },
                    ),
                    CustomDivider(space: Dimensions.space15, color: MyColor.getBorderColor()),
                    MenuRowWidget(
                      image: MyIcons.tradeIcon,
                      label: MyStrings.manageTrade,
                      onPressed: () {
                        Get.toNamed(RouteHelper.p2pOrderHistoryScreen);
                      },
                    ),
                    CustomDivider(space: Dimensions.space15, color: MyColor.getBorderColor()),
                    MenuRowWidget(
                      image: MyIcons.navWallet,
                      label: MyStrings.managePaymentMethod,
                      onPressed: () {
                        Get.toNamed(RouteHelper.paymentMethodScreen);
                      },
                    ),
                    verticalSpace(Dimensions.space10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
