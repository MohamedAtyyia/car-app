import 'package:flutter/material.dart';

class ShowDescribtion extends StatelessWidget {
  const ShowDescribtion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'رنجات المنيوم18 انش اسود و كروم-ديكو+كروم مقعد السائق كهربائي - دوسات جانبية - تحكم بالمقود مع تعديل يدوي- F1 - نظام المرتفعات-سايد بريك كهربائي-مرأه داخليكأوتو-Traction-USB-شاحن كهربائي-7مقاعد خلفي-والوسطى قابل للأغلاق- جناح خلفي- عواكس خلفية-سيرفسمنتظمبالوكالة '
                .trim(),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xff323836)
                : const Color(0xffF7F7FD),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // const SizedBox(width: 0),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.blueAccent,
                ),
              ),
              Text(
                'يوكن للسيارات المعتمدة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  // color: Color(0xff878B9B),
                ),
              ),

              Text(
                'كل السيارات',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  // color: Color(0xff878B9B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
