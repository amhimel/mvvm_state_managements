import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:mvvm_statemanagements/provider/theme_provider.dart';
import 'package:mvvm_statemanagements/screens/movie_screen.dart';
import 'package:mvvm_statemanagements/screens/splash_screen.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  //final navigationKey = NavigationService().navigatorKey;

  @override
  Widget build(BuildContext context) {
    //final themeProvider = Provider.of<ThemeProvider>(context);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider() /*..loadTheme() */,
        ),
      ],
      child: Consumer(
        builder: (context , ThemeProvider themeProvider, child) {
          return MaterialApp(
            navigatorKey:  getIt<NavigationService>().navigatorKey,   //navigationKey,
            title: "MVVM State Management",
            debugShowCheckedModeBanner: false,
            theme: themeProvider.themeData,
            home: MovieScreen(),//SplashScreen(),
          );
        }
      ),
    );
  }
}
