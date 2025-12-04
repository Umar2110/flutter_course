import 'package:flutter/material.dart';

import 'package:flutter_course/21/costum.dart';

void main() async {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final themecontroller = context.watch<ControllerPreference>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme: themecontroller.isdarrk ? DarkTheme.theme : LightTheme.theme,
      home: Costum(),
    );
  }
}
