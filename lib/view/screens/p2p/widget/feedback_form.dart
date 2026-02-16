import 'package:flutter/material.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/core/utils/style.dart';
import 'package:get/get.dart';
import 'package:vinance/data/controller/p2p/p2p_details_controller.dart';
import 'package:vinance/view/components/buttons/rounded_button.dart';
import 'package:vinance/view/components/text-form-field/custom_text_field.dart';

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  int selectedFeedback = 1;
  TextEditingController commentController = TextEditingController();
  bool isAnonymous = false;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<P2pDetailsController>(builder: (controller) {
      return Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => setState(() {
                        selectedFeedback = 1;
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                        decoration: BoxDecoration(color: selectedFeedback == 1 ? MyColor.greenSuccessColor : MyColor.getAppBarBackgroundColor(), borderRadius: BorderRadius.circular(Dimensions.cardRadius2)),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: MyColor.colorWhite),
                          child: const Icon(Icons.thumb_up_outlined, color: MyColor.colorGreen, size: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: Dimensions.space10),
                    InkWell(
                      onTap: () => setState(() {
                        selectedFeedback = 2;
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.space10, vertical: Dimensions.space10),
                        decoration: BoxDecoration(color: selectedFeedback == 2 ? MyColor.redCancelTextColor : MyColor.getAppBarBackgroundColor(), borderRadius: BorderRadius.circular(Dimensions.cardRadius2)),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: MyColor.colorWhite),
                          child: const Icon(Icons.thumb_down_outlined, color: MyColor.redCancelTextColor, size: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Dimensions.space20),
          CustomTextField(
            animatedLabel: false,
            needOutlineBorder: true,
            hintText: MyStrings.writeYourFeedback,
            labelText: MyStrings.comment,
            onChanged: (value) {},
            textInputType: TextInputType.emailAddress,
            inputAction: TextInputAction.next,
            controller: commentController,
            validator: (value) {
              return null;
            },
            maxLines: 4,
          ),
          const SizedBox(height: Dimensions.space20),
          RoundedButton(
            text: MyStrings.submit,
            isLoading: controller.isSubmitLoading,
            onPress: () {
              if (commentController.text.isNotEmpty) {
                controller.feedBack(type: selectedFeedback.toString(), comment: commentController.text);
              }
            },
          )
        ],
      );
    });
  }
}
