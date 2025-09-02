import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomBottomAppBar extends StatelessWidget {
  const CustomBottomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 50.h,
      color: Colors.transparent,
      child: Row(
        spacing: 8,
        children: [
          buildIcon(
            context: context,
            pathImage: 'assets/image_svg/Car Page - Call.svg',
          ),
          buildIcon(
            context: context,
            pathImage: 'assets/image_svg/Car Page - Chat by WHatsapp.svg',
          ),
          buildWidget(
            color: Color(0xff50536C),
            textColor: Colors.white,
            title: 'موقع السيارة',
            iconColor: Colors.white,
          ),
          buildWidget(
            color: Colors.white,
            textColor: Color(0xff50536C),
            title: 'احجز السيارة',
            iconColor: Color(0xff50536C),
          ),
        ],
      ),
    );
  }

  Widget buildIcon({
    required String pathImage,
    required BuildContext context,
  }) => CircleAvatar(
    backgroundColor: Theme.of(context).brightness == Brightness.dark
        ? const Color(0xff323836)
        : const Color(0xffF7F7FD),
    radius: 22,
    child: SvgPicture.asset(pathImage, width: 22, height: 22),
  );
  Widget buildWidget({
    required String title,
    required Color color,
    required Color textColor,
    required Color iconColor,
  }) => Expanded(
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
        border: BoxBorder.all(color: Color(0xff50536C)),
      ),
      // alignment: Ali,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          SvgPicture.asset(
            'assets/image_svg/Car Page - Book.svg',
            color: iconColor,
            width: 22,
            height: 22,
          ),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: textColor,
            ),
          ),
        ],
      ),
    ),
  );
}
