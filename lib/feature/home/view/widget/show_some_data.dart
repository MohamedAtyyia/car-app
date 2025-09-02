import 'package:car_app/core/util/extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ShowSomeData extends StatelessWidget {
  const ShowSomeData({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20,
      children: [
        _returnWidget(
          title: 'الممشي',
          subTitle: '2000',
          pathImage: 'assets/image_svg/Car Page - Slindr.svg',
        ),
        _returnWidget(
          title: 'سنة الصنع',
          subTitle: '2019',
          pathImage: 'assets/image_svg/Home - Ad2.svg',
        ),
        _returnWidget(
          title: 'المحرك/سلندر',
          subTitle: '6',
          pathImage: 'assets/image_svg/Home - Ad3.svg',
        ),
      ],
    );
  }

  Widget _returnWidget({
    required String title,
    required String subTitle,
    required String pathImage,
  }) => Builder(
    builder: (context) {
      return Container(
        width: context.width * .25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xff323836)
              : const Color(0xffF7F7FD),
        ),
        child: Column(
          spacing: 4,
          children: [
            const SizedBox(height: 6),
            SvgPicture.asset(pathImage, width: 30, height: 30),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xffC0C1CD),
              ),
            ),
            Text(
              subTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
      
              ),
            ),
          ],
        ),
      );
    }
  );
}
