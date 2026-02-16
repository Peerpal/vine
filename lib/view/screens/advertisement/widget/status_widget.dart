import 'package:flutter/material.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/core/utils/util.dart';
import 'package:get/get.dart';

class AdvertisementStatus extends StatelessWidget {
  final String status;
  final bool isType;
  const AdvertisementStatus({super.key, required this.status, required this.isType});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.space8, vertical: Dimensions.space2),
      decoration: BoxDecoration(
        color: isType ? MyUtils.getAdsTypeColor(status).withValues(alpha:  0.1) : MyUtils.getAdsStatusColor(status).withValues(alpha:  0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        isType ? MyUtils.getAdsType(status).tr : MyUtils.getAdsStatus(status).tr,
        style: regularDefault.copyWith(color: isType ? MyUtils.getAdsTypeColor(status) : MyUtils.getAdsStatusColor(status)),
      ),
    );
  }
}
