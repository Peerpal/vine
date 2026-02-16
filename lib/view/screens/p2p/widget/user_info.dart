import 'package:flutter/material.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/model/user/user_model.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';

import 'package:get/get.dart';

class UserInfo extends StatelessWidget {
  final User? user;
  const UserInfo({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>  Get.toNamed(RouteHelper.p2pUserProfileScreen, arguments: user?.id?.toString()),
     
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
        child: Column(
          children: [
            row(title: MyStrings.name, subtitle: '${user?.firstname} ${user?.lastname}'),
            const SizedBox(height: Dimensions.space10),
            row(title: MyStrings.mobile, subtitle: '${user?.mobile}'),
            const SizedBox(height: Dimensions.space10),
            row(title: MyStrings.email, subtitle: '${user?.email}'),
            const SizedBox(height: Dimensions.space20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CardColumn(
                  header: MyStrings.emailVerified,
                  body: user?.ev == "1" ? 'Yes' : "NO",
                  alignmentCenter: true,
                  bodyTextStyle: regularDefault.copyWith(color: user?.ev == "1" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                ),
                CardColumn(
                  header: MyStrings.mobileVerified,
                  body: user?.sv == "1" ? 'Yes' : "NO",
                  alignmentCenter: true,
                  bodyTextStyle: regularDefault.copyWith(color: user?.sv == "1" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                ),
                CardColumn(
                  header: MyStrings.kycVerified,
                  body: user?.kv == "1" ? 'Yes' : "NO",
                  alignmentCenter: true,
                  bodyTextStyle: regularDefault.copyWith(color: user?.kv == "1" ? MyColor.greenSuccessColor : MyColor.redCancelTextColor),
                ),
              ],
            ),
            const SizedBox(height: Dimensions.space10),
          ],
        ),
      ),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
        Text(subtitle, style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor())),
      ],
    );
  }
}
