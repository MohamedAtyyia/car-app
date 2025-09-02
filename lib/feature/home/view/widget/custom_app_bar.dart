import 'package:car_app/core/util/extention.dart';
import 'package:car_app/feature/home/view/widget/custom_Switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as badges;
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 30, right: 6, left: 6),
      height: context.height * .1,
      color: Color(0xff616377),
      child: Row(
        spacing: 12,
        children: [
          badges.Badge(
            label: Text('0'),
            child: SvgPicture.asset(
              'assets/image_svg/Home - Notification .svg',
              width: 22,
            ),
          ),
          CustomSwitch(),
          Spacer(flex: 1),
          SvgPicture.asset('assets/image_svg/Home - menu.svg', width: 22),
        ],
      ),
    );
  }
}

