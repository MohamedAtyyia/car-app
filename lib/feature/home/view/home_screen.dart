import 'package:car_app/core/router/app_rout_name.dart';
import 'package:car_app/core/util/extention.dart';
import 'package:car_app/feature/home/view/widget/carousel_slider_widget.dart';
import 'package:car_app/feature/home/view/widget/country_car.dart';
import 'package:car_app/feature/home/view/widget/custom_app_bar.dart';
import 'package:car_app/feature/home/view/widget/form_search.dart';
import 'package:car_app/feature/home/view/widget/list_view_to_show_story.dart';
import 'package:car_app/feature/home/view/widget/sliver_grid_View.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Column(
              spacing: 12,
              children: [
                CustomAppBar(),
                StoriesWidget(),
                CustomCarouselSlider(),
                FormSearch(),
                CountryCar(),
                SizedBox(height: 3),
              ],
            ),
          ),
          CustomGridView(onTap: ()=>context.pushNamed(AppRoutName.detailsScreen),),
          SliverToBoxAdapter(
            child: Image.asset('assets/image_png/Image_2.png'),
          ),
        ],
      ),
    );
  }
}

