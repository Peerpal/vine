import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/controller/advertisement/advertisement_controller.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/text-form-field/custom_text_field.dart';

class AdsDetails extends StatelessWidget {
  const AdsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return GetBuilder<AdvertisementController>(builder: (controller) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space15),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: Dimensions.space20),
              CustomTextField(
                animatedLabel: false,
                needOutlineBorder: true,
                labelText: MyStrings.paymentDetails.tr,
                hintText: MyStrings.adsPaymentDetails,
                controller: controller.paymentDetailsController,
                onChanged: (value) {},
                textInputType: TextInputType.emailAddress,
                inputAction: TextInputAction.next,
                validator: (value) {
                  if (value.isEmpty) {
                    return MyStrings.paymentDetailsAreRequired.tr;
                  }
                  return null;
                },
                maxLines: 4,
              ),
              const SizedBox(height: Dimensions.space20),
              CustomTextField(
                animatedLabel: false,
                needOutlineBorder: true,
                labelText: MyStrings.termsOfTrade.tr,
                hintText: MyStrings.termsAndConditionsOfTrade.tr,
                controller: controller.termsController,
                onChanged: (value) {},
                textInputType: TextInputType.emailAddress,
                inputAction: TextInputAction.next,
                validator: (value) {
                  if (value.isEmpty) {
                    return MyStrings.termsOfTradeAreRequired.tr;
                  }
                  return null;
                },
                maxLines: 5,
              ),
              const SizedBox(height: Dimensions.space20),
              CustomTextField(
                animatedLabel: false,
                needOutlineBorder: true,
                labelText: MyStrings.autoReplyText.tr,
                hintText: "",
                controller: controller.autoReplayTextController,
                onChanged: (value) {},
                textInputType: TextInputType.emailAddress,
                inputAction: TextInputAction.next,
                validator: (value) {
                  if (value.isEmpty) {
                    return MyStrings.termsOfTradeAreRequired.tr;
                  }
                  return null;
                },
                maxLines: 5,
              ),
              const SizedBox(height: Dimensions.space20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: RoundedButton(
                          isOutlined: true,
                          color: MyColor.getScreenBgSecondaryColor(),
                          borderColor: MyColor.getPrimaryColor(),
                          isColorChange: true,
                          text: MyStrings.prev,
                          onPress: () {
                            controller.changeStep(1);
                          })),
                  const SizedBox(width: Dimensions.space10),
                  Expanded(
                    child: RoundedButton(
                      text: MyStrings.save,
                      isLoading: controller.isSubmitLoading,
                      onPress: () {
                        if (formKey.currentState!.validate()) {
                          controller.saveStep3();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
