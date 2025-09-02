import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ShowDetails extends StatelessWidget {
  const ShowDetails({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      spacing: 2,
      children: [
        showItemDetails(title: 'اللون الخارجي', subTitle: 'ابيض'),
        showItemDetails(title: 'اللون الداخلى', subTitle: 'بيج'),
        showItemDetails(title: 'نوع المقعد', subTitle: 'مخمل'),
        showItemDetails(title: ' فتحة السقف', icon: Icons.check),
        showItemDetails(title: 'كاميرا خلفية', icon: Icons.clear),
        showItemDetails(title: 'سينسر', subTitle: 'أمامي- خلفي'),
        showItemDetails(title: 'سليندر', subTitle: '6'),
        showItemDetails(title: 'ناقل حركة', subTitle: 'أوتوماتيك'),
      ],
    );
  }

  Widget showItemDetails({
    required String title,
    String? subTitle,
    IconData? icon,
  }) => Builder(
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xff323836)
              : const Color(0xffF7F7FD),
        ),
        child: Row(
          spacing: 12,
          children: [
            const SizedBox(width: 12),
            SvgPicture.asset(
              'assets/image_svg/Menu - Partner.svg',
              width: 20,
              height: 20,
              color: Colors.black,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            Spacer(flex: 1),
            subTitle == null
                ? Icon(icon, size: 22)
                : Text(
                    subTitle,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
            Spacer(flex: 1),
            // const SizedBox(width: 12),
          ],
        ),
      );
    },
  );
}
