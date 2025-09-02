import 'package:flutter/material.dart';

class CountryCar extends StatefulWidget {
  const CountryCar({super.key});

  @override
  State<CountryCar> createState() => _CountryCarState();
}

class _CountryCarState extends State<CountryCar> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        spacing: 14,
        children: [
          showItem(brand: 'اسيوي'),
          showItem(brand: 'اوربي'),
          showItem(brand: 'امريكي'),
        ],
      ),
    );
  }

  Widget showItem({required String brand}) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Color(0xff42455C),
        ),
        child: Text(
          brand,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
