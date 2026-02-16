import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/view/screens/advertisement/widget/status_widget.dart';
import 'package:get/get.dart';

class AdvertisementCard extends StatelessWidget {
  final AdvertisementModel ads;

  const AdvertisementCard({super.key, required this.ads});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space20, vertical: Dimensions.space10),
      decoration: BoxDecoration(color: MyColor.getScreenBgSecondaryColor(), borderRadius: BorderRadius.circular(Dimensions.cardRadius1)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          statusRow(title: MyStrings.type, status: AdvertisementStatus(status: ads.type ?? '0', isType: true)),
          const SizedBox(height: Dimensions.space15),
          statusRow(title: MyStrings.status, status: AdvertisementStatus(status: ads.status ?? '0', isType: false)),
          const SizedBox(height: Dimensions.space15),
          row(title: MyStrings.asset, subtitle: '${ads.asset?.symbol} ${ads.asset?.name}'),
          const SizedBox(height: Dimensions.space15),
          row(title: MyStrings.fiat, subtitle: '${ads.fiat?.symbol}'),
          row(title: '', subtitle: '${ads.fiat?.name}'),
          const SizedBox(height: Dimensions.space15),
          row(title: MyStrings.rate, subtitle: '${StringConverter.formatNumberPrecision(ads.price ?? '', precision: 8)} ${ads.fiat?.symbol}/${ads.asset?.symbol}'),
          row(title: '', subtitle: ads.priceType == '1' ? MyStrings.fixed.tr : '${MyStrings.margin.tr} (${ads.priceMargin ?? ''}%)', subtitleStyle: lightDefault.copyWith(color: ads.priceType == '1' ? MyColor.pendingColor : MyColor.getPrimaryColor())),
          const SizedBox(height: Dimensions.space10),
          statusRow(
            title: MyStrings.publishStatus,
            status: Container(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.space8, vertical: Dimensions.space2),
              decoration: BoxDecoration(
                color: ads.publishStatus == '1' ? MyColor.greenSuccessColor.withValues(alpha: 0.1) : MyColor.redCancelTextColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(Dimensions.defaultRadius),
              ),
              child: Text(
                ads.publishStatus == '1' ? MyStrings.yes.tr : MyStrings.no.tr,
                style: regularDefault.copyWith(
                  color: ads.publishStatus == '1' ? MyColor.greenSuccessColor : MyColor.redCancelTextColor,
                ),
              ),
            ),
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
