import 'package:contact_app/Screen/homeScreen/home_Screen.dart';
import 'package:contact_app/Screen/splashScreen/splash_Screen.dart';
import 'package:contact_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:Size(402, 847) ,
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.splashRoutesName,
          routes: {
            AppRoutes.splashRoutesName:(context)=>SplashScreen(),
            AppRoutes.homeRoutesName:(context)=>HomeScreen(),
      
      
      
          },
      
      
      ),
    );
  }
}
