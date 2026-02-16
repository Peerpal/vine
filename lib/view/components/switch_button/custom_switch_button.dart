import 'package:flutter/material.dart';

import '../../../core/utils/my_color.dart';
import 'my_switch_widget.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget? activeWidget, deActiveWidget;
  final double? width, height, toggleSize;
  final Color? activeColor, deActiveColor;
  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeWidget,
    this.deActiveWidget,
    this.height,
    this.width,
    this.toggleSize,
    this.activeColor,
    this.deActiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return MySwitchWidget(
      activeIcon: activeWidget ?? const Icon(Icons.nightlight, size: 18, color: MyColor.primaryColorDark),
      inactiveIcon: deActiveWidget ?? const Icon(Icons.sunny, size: 18, color: MyColor.colorGrey),
      width: width ?? 55.0,
      height: height ?? 30.0,
      valueFontSize: 11.0,
      toggleSize: toggleSize ?? 20.0,
      value: value,
      borderRadius: 30.0,
      toggleColor: MyColor.colorWhite,
      activeColor: activeColor ?? MyColor.primaryColorDark,
      inactiveColor: deActiveColor ?? MyColor.getScreenBgColor(),
      padding: 4.0,
      showOnOff: false,
      onToggle: onChanged,
    );
  }
}
