import 'package:flutter/material.dart';

class StoriesWidget extends StatelessWidget {
  const StoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 105,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemCount: 16,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.red,
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 26,
                      backgroundImage: AssetImage(
                        "assets/image_png/Image_1.png",
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                'تويتا ',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
            ],
          );
        },
      ),
    );
  }
}
