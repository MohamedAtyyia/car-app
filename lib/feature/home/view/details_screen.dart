import 'package:car_app/feature/home/view/widget/bottom_appbar.dart';
import 'package:car_app/feature/home/view/widget/show_care_image.dart';
import 'package:car_app/feature/home/view/widget/show_describtion.dart';
import 'package:car_app/feature/home/view/widget/show_details.dart';
import 'package:car_app/feature/home/view/widget/show_price.dart';
import 'package:car_app/feature/home/view/widget/show_some_data.dart';
import 'package:car_app/feature/home/view/widget/sliver_grid_View.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomAppBar(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                spacing: 12,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ShowCarImage(),
                      Positioned(
                        right: 0,
                        left: 0,
                         bottom: -50, child: ShowSomeData()),
                    ],
                  ),
                  SizedBox(height: 30),
                  ShowPrice(),
                  ShowDetails(),
                  ShowDescribtion(),
                ],
              ),
            ),
            CustomGridView(),
          ],
        ),
      ),
    );
  }
}

