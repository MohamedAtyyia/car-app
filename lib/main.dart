import 'package:car_app/core/router/app_rout_name.dart';
import 'package:car_app/core/router/app_router.dart';
import 'package:car_app/core/them/dark_them.dart';
import 'package:car_app/core/them/light_them.dart';
import 'package:car_app/feature/home/manager/them.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  Get.put<ThemeController>(ThemeController(prefs));

  runApp(const CarApp());
  // runApp(DevicePreview(builder: (context) => const CarApp()));
}

class CarApp extends StatelessWidget {
  const CarApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return Obx(() {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: lightThem(),
            darkTheme: darkThem(),
            themeMode: themeCtrl.isDarkMode.value
                ? ThemeMode.dark
                : ThemeMode.light,
            initialRoute: AppRoutName.homescreen,
            onGenerateRoute: AppRouter.ongenerate,
          );
        });
      },
    );
  }
}
