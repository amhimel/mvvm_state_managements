import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:mvvm_statemanagements/screens/movie_screen.dart';
import 'package:mvvm_statemanagements/screens/splash_screen.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';

class App extends StatelessWidget {
  const App({super.key});

  //final navigationKey = NavigationService().navigatorKey;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey:  getIt<NavigationService>().navigatorKey,   //navigationKey,
      title: "MVVM State Management",
      debugShowCheckedModeBanner: false,
      theme: MyAppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
