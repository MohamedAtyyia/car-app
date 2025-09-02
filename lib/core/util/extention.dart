import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;
}



extension NavigationExtension on BuildContext {
  /// Pop the current screen
  void pop([Object? result]) {
    Navigator.of(this).pop(result);
  }

  /// Push a new named route
  void pushNamed(String routeName, {Object? arguments}) {
    Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  /// Replace current screen with a new one
  void pushReplacementNamed(String routeName, {Object? arguments}) {
    Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
  }

  /// Push a route and remove all previous ones (useful for onboarding or login)
  void pushNamedAndRemoveUntil(String routeName, {Object? arguments}) {
    Navigator.of(this).pushNamedAndRemoveUntil(
      routeName,
      (route) => false, // remove all previous routes
      arguments: arguments,
    );
  }
}
