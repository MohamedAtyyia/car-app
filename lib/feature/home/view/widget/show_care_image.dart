import 'package:car_app/core/util/extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ShowCarImage extends StatelessWidget {
  const ShowCarImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          'https://tse2.mm.bing.net/th/id/OIP.7pka9c9YvqKmClqO3c25oQHaEK?w=1024&h=576&rs=1&pid=ImgDetMain&o=7&rm=3',
          height: context.height * .3,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            spacing: 6,
            children: [
              _builtIcon(
                onTap: () => context.pop(),
                pathImage: 'assets/image_svg/Back.svg',
              ),
              Spacer(flex: 1),

              _builtIcon(
                onTap: () {},
                pathImage: 'assets/image_svg/Menu - Fav.svg',
              ),
              _builtIcon(
                onTap: () {},
                pathImage: 'assets/image_svg/Car Page - Share.svg',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _builtIcon({required String pathImage, required VoidCallback onTap}) =>
      InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .4),
            borderRadius: BorderRadius.circular(30),
          ),
          child: SvgPicture.asset(pathImage, width: 20, height: 20),
        ),
      );
}
