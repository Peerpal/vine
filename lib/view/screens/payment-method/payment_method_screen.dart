import 'package:flutter/material.dart';
import 'package:vinance/core/helper/string_format_helper.dart';
import 'package:vinance/core/route/route.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:vinance/data/controller/payment_method/payment_method_controller.dart';
import 'package:vinance/data/repo/payment_method/payment_method_repo.dart';
import 'package:vinance/data/services/api_service.dart';
import 'package:vinance/view/components/animated_widget/expanded_widget.dart';
import 'package:vinance/view/components/app-bar/app_main_appbar.dart';
import 'package:vinance/view/components/bottom-sheet/custom_bottom_sheet_plus.dart';
import 'package:vinance/view/components/custom_loader/custom_loader.dart';
import 'package:vinance/view/components/divider/custom_spacer.dart';
import 'package:get/get.dart';
import 'package:vinance/view/components/no_data.dart';
import 'package:vinance/view/components/shimmer/history_list_data_shimmer.dart';
import 'package:vinance/view/screens/payment-method/widget/method_bottom_sheet.dart';
import 'package:vinance/view/screens/payment-method/widget/method_card.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  final ScrollController scrollController = ScrollController();

  fetchData() {
    Get.find<PaymentMethodController>().getData(shouldLoading: false);
  }

  void scrollListener() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      if (Get.find<PaymentMethodController>().hasNext()) {
        fetchData();
      }
    }
  }

  @override
  void initState() {
    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(PaymentMethodRepo());
    final controller = Get.put(PaymentMethodController());
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((t) {
      controller.initData();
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
    return Scaffold(
      backgroundColor: MyColor.getScreenBgColor(),
      appBar: AppMainAppBar(
        isTitleCenter: true,
        isProfileCompleted: true,
        title: MyStrings.paymentMethod,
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
                    Get.toNamed(RouteHelper.addPaymentMethodScreen);
                  },
                  icon: Icon(Icons.add, color: MyColor.getAppBarContentColor()),
                ),
              ),
            ),
          ),
          horizontalSpace(Dimensions.space10),
        ],
      ),
      body: GetBuilder<PaymentMethodController>(
        builder: (controller) {
          return controller.isLoading
              ? const HistoryListDataShimmer(length: 10)
              : !controller.isLoading && controller.methodList.isEmpty
                  ? SizedBox(height: context.height, width: context.width, child: const NoDataWidget())
                  : RefreshIndicator(
                      onRefresh: () async {
                        controller.initData();
                      },
                      backgroundColor: MyColor.getScreenBgColor(),
                      color: MyColor.colorWhite,
                      child: Padding(
                        padding: Dimensions.screenPaddingHV,
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                          controller: scrollController,
                          separatorBuilder: (context, index) => const SizedBox(height: Dimensions.space15),
                          itemCount: controller.methodList.length + 1,
                          itemBuilder: (context, index) {
                            if (controller.methodList.length == index) {
                              return controller.hasNext() ? const CustomLoader(isPagination: true) : const SizedBox();
                            }
                            final method = controller.methodList[index];
                            return GestureDetector(
                              onTap: () {
                                CustomBottomSheetPlus(
                                  isNeedPadding: false,
                                  bgColor: MyColor.transparentColor,
                                  child: PaymentMethodHistoryBottomSheet(method: method),
                                ).show(context);
                              },
                              child: MethodCard(method: method),
                            );
                          },
                        ),
                      ),
                    );
        },
      ),
    );
  }

  Row row({required String title, required String subtitle, TextStyle? subtitleStyle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
        ),
        Expanded(
          child: Text(
            subtitle,
            style: subtitleStyle ?? lightDefault.copyWith(color: MyColor.getSecondaryTextColor()),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
