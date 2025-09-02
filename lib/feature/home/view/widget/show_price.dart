import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ShowPrice extends StatelessWidget {
  const ShowPrice({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
           color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xff323836)
              : const Color(0xffF7F7FD),
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'يوكن حالة جديدة',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Text(
                'ك.د 8,700',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),

        Container(
          margin: EdgeInsets.symmetric(horizontal: 12),
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Color(0xffA55959),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            spacing: 16,
            children: [
              const SizedBox(width: 2),
              SvgPicture.asset(
                'assets/image_svg/Car Page - Makfula.svg',
                width: 16,
                height: 16,
              ),
              Text(
                'مكفولة حتي 70000  كم',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
