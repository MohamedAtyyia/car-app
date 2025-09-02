import 'package:car_app/core/util/extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemGridView extends StatelessWidget {
  const ItemGridView({super.key, this.onTap});
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              color: Color(0xffD5DBE5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                Text(
                  'name car',

                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                Container(width: 2, height: 12, color: Color(0xff50546A)),
                Text(
                  'يوكن',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                Container(width: 2, height: 12, color: Color(0xff50546A)),
                Text(
                  'الفئة الرابعة',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Image.network(
                'https://tse2.mm.bing.net/th/id/OIP.7pka9c9YvqKmClqO3c25oQHaEK?w=1024&h=576&rs=1&pid=ImgDetMain&o=7&rm=3',

              ),
              Positioned(
                bottom: -50,
                child: Row(
                  spacing: 2,
                  children: [
                    returnWidget(
                      title: 'السعر',
                      subTitle: '12700',
                      pathImage: 'assets/image_svg/Home - ad1.svg',
                    ),

                    returnWidget(
                      title: 'كم',
                      subTitle: '20000',
                      pathImage: 'assets/image_svg/Home - Ad3.svg',
                    ),
                    returnWidget(
                      title: 'مكفولة ل',
                      subTitle: '2021',
                      pathImage: 'assets/image_svg/Home - Ad4.svg',
                    ),
                    returnWidget(
                      title: 'سنة الصنع',
                      subTitle: '2019',
                      pathImage: 'assets/image_svg/Home - Ad2.svg',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget returnWidget({
    required String title,
    required String subTitle,
    required String pathImage,
  }) => Builder(
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Color(0xffF7F7FD),
        ),
        width: context.width * .12,
        child: Column(
          spacing: 2,
          children: [
            const SizedBox(height: 4),
            SvgPicture.asset(pathImage, width: 20, height: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xff87899A),
              ),
            ),
            Text(
              subTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xff87899A),
              ),
            ),
          ],
        ),
      );
    },
  );
}
