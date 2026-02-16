import 'package:flutter/material.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/model/user/user_model.dart';
import 'package:vinance/view/components/column_widget/card_column.dart';

import 'package:get/get.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/image/my_network_image_widget.dart';

class UserInfoHeaderInfo extends StatelessWidget {
  final User? user;
  const UserInfoHeaderInfo({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
      // decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.cardRadius1), color: MyColor.getScreenBgSecondaryColor()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: Dimensions.space75,
            height: Dimensions.space75,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(Dimensions.space20)),
            // child: Center(
            //   child: Text(
            //     '${user?.firstname?[0] ?? ''}${user?.lastname?[0] ?? ''}',
            //     style: boldOverLarge.copyWith(color: MyColor.colorWhite),
            //   ),
            // ),
            child: user?.image == "" || user?.image == null
                ? Center(
                    child: Text(
                      '${(user?.firstname?[0] ?? '').toUpperCase()}${(user?.lastname?[0] ?? '').toUpperCase()}',
                      style: boldOverLarge.copyWith(color: MyColor.colorWhite),
                    ),
                  )
                : MyNetworkImageWidget(
                    imageUrl: user?.getUserImage() ?? "",
                    isProfile: true,
                  ),
          ),
          verticalSpace(Dimensions.space15),
          Row(
            children: [
              Text('${user?.getFullName()}', style: boldOverLarge.copyWith(fontSize: Dimensions.fontOverLarge, color: MyColor.getSecondaryTextColor())),
              horizontalSpace(Dimensions.space10),
              if (user?.kv == "1") ...[
                const Icon(Icons.verified, color: MyColor.greenSuccessColor, size: Dimensions.space20),
              ]
            ],
          ),
          verticalSpace(Dimensions.space10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              checkRow(
                isCheck: user?.ev ?? "0",
                title: MyStrings.email,
              ),
              horizontalSpace(Dimensions.space10),
              checkRow(
                isCheck: user?.sv ?? "0",
                title: MyStrings.sms,
              ),
              horizontalSpace(Dimensions.space10),
              checkRow(
                isCheck: user?.kv ?? "0",
                title: MyStrings.kyc,
              ),
            ],
          ),
          const SizedBox(height: Dimensions.space10),
        ],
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

  Row checkRow({required String title, required String isCheck, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (isCheck == "1") ...[
          const Icon(Icons.check, size: Dimensions.space15, color: MyColor.greenSuccessColor)
        ] else ...[
          const Icon(Icons.close, size: Dimensions.space15, color: MyColor.redCancelTextColor),
        ],
        horizontalSpace(Dimensions.space5),
        Text(title.tr, style: regularDefault.copyWith(color: MyColor.getLabelTextColor())),
      ],
    );
  }
}
