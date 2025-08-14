import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'app.dart';

void main() {
  setupLocator();
  runApp(const App());
}
