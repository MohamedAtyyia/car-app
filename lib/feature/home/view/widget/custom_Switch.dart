import 'package:car_app/feature/home/manager/them.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSwitch extends StatefulWidget {
  const CustomSwitch({super.key});

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    final ThemeController ctrl = Get.find();

    return Obx(
      () => Switch(
        value: ctrl.isDarkMode.value,
        onChanged: (val) => ctrl.setDark(val),
      ),
    );
  }
}
