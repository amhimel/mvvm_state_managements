import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NavigationService {
  late GlobalKey<NavigatorState> navigatorKey;

  NavigationService() {
    navigatorKey = GlobalKey<NavigatorState>();
  }

  navigate(Widget widget) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => widget),
      // CupertinoPageRoute(
      //   builder: (context) => widget,
      // ),
    );
  }

  navigateReplace(Widget widget) {
    return navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(builder: (context) => widget),
      // CupertinoPageRoute(
      //   builder: (context) => widget,
      // ),
    );
  }

  //dynamic dialog create
  Future<void> showDialog( /*BuildContext? context  , */ Widget widget) async {
    await showAdaptiveDialog(
      barrierDismissible: true,
      context: /* context ?? */ navigatorKey.currentContext!,
      builder: (context) => widget,
    );
  }
  void showSnackBar(String message) {
    final context = navigatorKey.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message,
            style: const TextStyle(fontSize: 16 , color: Colors.white,),
            textAlign: TextAlign.start,

          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}
