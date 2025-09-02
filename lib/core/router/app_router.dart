import 'package:car_app/core/router/app_rout_name.dart';
import 'package:car_app/feature/home/view/details_screen.dart';
import 'package:car_app/feature/home/view/home_screen.dart';
import 'package:flutter/material.dart';


abstract class AppRouter {
  static Route? ongenerate(RouteSettings settings) {
    switch(settings.name){
      case AppRoutName.homescreen:
      return PageRouteAnimation(child: HomeScreen(),direction: AxisDirection.right);
      case AppRoutName.detailsScreen:
      return PageRouteAnimation(child: DetailsScreen(),direction: AxisDirection.right);
      default:
      return null;
    }

  }
}

class PageRouteAnimation extends PageRouteBuilder {
  PageRouteAnimation({required this.direction, required this.child})
    : super(
        reverseTransitionDuration: const Duration(milliseconds: 350),
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animaition, secondaryAnimation) => child,
      );
  final Widget child;
  final AxisDirection direction;
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SlideTransition(
    position: Tween<Offset>(
      begin: getBeginigOffest(),
      end: Offset.zero,
    ).animate(animation),
    child: child,
  );
  Offset getBeginigOffest() {
    switch (direction) {
      case AxisDirection.up:
        return const Offset(0, 1);
      case AxisDirection.down:
        return const Offset(0, -1);
      case AxisDirection.right:
        return const Offset(1, 0);
      default:
        return const Offset(-1, 0);
    }
  }
}
