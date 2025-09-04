import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:mvvm_statemanagements/provider/theme_provider.dart';
import 'package:mvvm_statemanagements/screens/movie_screen.dart';
import 'package:mvvm_statemanagements/screens/splash_screen.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'enums/theme_enum.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context , WidgetRef ref) {
    final themeState =  ref.watch(themeProvider);
    return MaterialApp(
      navigatorKey: getIt<NavigationService>().navigatorKey,
      //navigationKey,
      title: "MVVM State Management",
      debugShowCheckedModeBanner: false,
      theme: themeState == ThemeEnum.dark
          ? MyAppTheme.darkTheme
          : MyAppTheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
