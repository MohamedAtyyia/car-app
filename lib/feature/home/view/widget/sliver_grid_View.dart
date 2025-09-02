import 'package:car_app/feature/home/view/widget/item_grid_view.dart';
import 'package:flutter/material.dart';

class CustomGridView extends StatelessWidget {
  const CustomGridView({super.key, this.onTap});
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 2 / 2,
      ),
      itemCount: 12,
      itemBuilder: (context, index) => ItemGridView(
        onTap:onTap,
      ),
    );
  }
}
