import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vinance/core/utils/dimensions.dart';
import 'package:vinance/core/utils/style.dart';
import '../../../../../core/utils/my_color.dart';

class GenericMultiDropdown<T> extends StatefulWidget {
  final String? title;
  final List<T> selectedValues; // Changed from a single value to a list
  final List<T>? list;
  final ValueChanged<List<T>>? onChanged; // Callback for selected items
  final double paddingLeft;
  final double titleSpace;
  final double paddingRight;
  final double radius;
  final bool isShowTitle;
  final Color? bgColor;
  final Color? dropdownColor;
  final TextStyle? titleStyle;
  final Color? iconEnabledColor;
  final String Function(T) displayItem;

  const GenericMultiDropdown({
    super.key,
    this.isShowTitle = true,
    this.titleSpace = 10,
    this.title,
    this.paddingLeft = 10,
    this.paddingRight = 10,
    this.radius = Dimensions.defaultRadius,
    this.titleStyle,
    this.dropdownColor,
    required this.selectedValues,
    this.list,
    this.bgColor,
    this.iconEnabledColor,
    this.onChanged,
    required this.displayItem,
  });

  @override
  State<GenericMultiDropdown<T>> createState() => _GenericMultiDropdownState<T>();
}

class _GenericMultiDropdownState<T> extends State<GenericMultiDropdown<T>> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.isShowTitle) Text((widget.title ?? "").tr, style: widget.titleStyle ?? regularDefault),
        if (widget.isShowTitle) SizedBox(height: widget.titleSpace),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: widget.bgColor ?? MyColor.getScreenBgSecondaryColor(),
            borderRadius: BorderRadius.all(Radius.circular(widget.radius)),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: widget.paddingLeft, right: widget.paddingRight),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<T>(
                isExpanded: true,
                menuMaxHeight: 300,
                hint: Text(
                  widget.selectedValues.isNotEmpty ? widget.selectedValues.map(widget.displayItem).join(', ').tr : ''.tr,
                  style: regularDefault.copyWith(fontSize: Dimensions.fontExtraSmall, color: MyColor.colorWhite),
                ),
                iconEnabledColor: widget.iconEnabledColor ?? MyColor.primaryColor,
                dropdownColor: widget.dropdownColor ?? MyColor.getScreenBgSecondaryColor(),
                onChanged: null, // Disable the default behavior for single selection
                items: widget.list?.map(
                  (value) {
                    return DropdownMenuItem<T>(
                      value: value,
                      child: Text(
                        widget.displayItem(value).tr,
                        style: regularDefault.copyWith(color: MyColor.getLabelTextColor()),
                      ),
                    );
                  },
                ).toList(),
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                  // setState(() {
                  //   isExpanded = !isExpanded;
                  // });
                  // if (isExpanded) {
                  //   _showMultiSelectDialog();
                  // }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showMultiSelectDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text((widget.title ?? "").tr),
              content: SingleChildScrollView(
                child: Column(
                  children: widget.list
                          ?.map(
                            (item) => CheckboxListTile(
                              title: Text(widget.displayItem(item).tr),
                              value: widget.selectedValues.contains(item),
                              onChanged: (bool? isChecked) {
                                setState(() {
                                  if (isChecked == true) {
                                    widget.selectedValues.add(item);
                                  } else {
                                    widget.selectedValues.remove(item);
                                  }
                                });
                              },
                            ),
                          )
                          .toList() ??
                      [],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'.tr),
                ),
                TextButton(
                  onPressed: () {
                    widget.onChanged?.call(widget.selectedValues);
                    Navigator.of(context).pop();
                  },
                  child: Text('OK'.tr),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
