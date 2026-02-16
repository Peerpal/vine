import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/advertisement/advertisement_controller.dart';
import 'package:vinance/data/model/advertisement/advertisement_create_data.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/dropdown/generic_drop_down.dart';
import 'package:vinance/view/components/snack_bar/show_custom_snackbar.dart';

class AssetsComponents extends StatelessWidget {
  const AssetsComponents({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdvertisementController>(builder: (controller) {
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.defaultRadius)),
        child: Column(
          children: [
            GenericDropdown<CoinModel>(
              displayItem: (t) => t.symbol ?? '',
              list: controller.assetList,
              selectedValue: controller.selectedAsset.id != "-1" ? controller.selectedAsset : null,
              bgColor: MyColor.getScreenBgSecondaryColor(),
              title: MyStrings.selectAsset,
              titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
              onChanged: (value) {
                if (value != null) {
                  controller.changeSelectedCoin(value, false);
                }
              },
            ),
            const SizedBox(height: Dimensions.space20),
            GenericDropdown<CoinModel>(
              displayItem: (t) => t.symbol ?? '',
              list: controller.fiatList,
              selectedValue: controller.selectedFiat.id != "-1" ? controller.selectedFiat : null,
              bgColor: MyColor.getScreenBgSecondaryColor(),
              title: MyStrings.fiatCurrency,
              titleStyle: regularLarge.copyWith(color: MyColor.getLabelTextColor()),
              onChanged: (value) {
                if (value != null) {
                  controller.changeSelectedCoin(value, true);
                }
              },
            ),
            const SizedBox(height: Dimensions.space30),
            RoundedButton(
              text: MyStrings.next,
              isLoading: controller.isSubmitLoading,
              onPress: () {
                if (controller.selectedFiat.id != '-1' && controller.selectedAsset.id != '-1') {
                  controller.saveAdvertisement();
                } else {
                  CustomSnackBar.error(errorList: [MyStrings.selectedFiatCurrency, MyStrings.selectAssetField]);
                }
              },
            )
          ],
        ),
      );
    });
  }
}
