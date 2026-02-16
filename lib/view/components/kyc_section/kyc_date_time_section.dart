import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/my_strings.dart';
import 'package:vinance/data/model/global/kyc/global_keyc_formData.dart';
import 'package:vinance/data/model/kyc/kyc_form_model.dart';
import 'package:vinance/view/components/text-form-field/custom_text_field.dart';

class KycDateTimeSection extends StatelessWidget {
  GlobalFormModel model;
  Function onChanged;
  Function onTap;
  TextEditingController? controller;
  KycDateTimeSection({
    super.key,
    required this.model,
    required this.onTap,
    required this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      instructions: model.instruction,
      isRequired: model.isRequired == 'optional' ? false : true,
      hintText: (model.name ?? '').toString().capitalizeFirst,
      needOutlineBorder: true,
      labelText: model.name ?? '',
      controller: controller,
      textInputType: TextInputType.datetime,
      readOnly: true,
      validator: (value) {
        print(model.isRequired);
        if (model.isRequired != 'optional' && value.toString().isEmpty) {
          return '${model.name.toString().capitalizeFirst} ${MyStrings.isRequired}';
        } else {
          return null;
        }
      },
      onTap: () {
        onTap();
      },
      onChanged: (value) => onChanged(value),
    );
  }
}
