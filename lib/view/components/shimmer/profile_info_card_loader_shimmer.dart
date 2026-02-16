import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/data/controller/common/theme_controller.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:vinance/view/components/shimmer/account_info_card_loader_shimmer.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';

import '../../../core/utils/dimensions.dart';

class ProfileInfoCardLoaderShimmer extends StatelessWidget {
  const ProfileInfoCardLoaderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(builder: (controller) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const AccountInfoCardLoaderShimmer(),
            verticalSpace(Dimensions.space30),
            const Expanded(child: HistoryListDataShimmer(length: 10,))
          ],
        ),
      );
    });
  }
}
