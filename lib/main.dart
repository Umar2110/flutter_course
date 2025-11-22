import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:flutter_course/15/counter_provider.dart';
import 'package:flutter_course/15/screen_A.dart';
import 'package:flutter_course/17/asynctest.dart';
import 'package:flutter_course/18/networking.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ControllerPreference()),
        ChangeNotifierProvider(create: (_) => CounterProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themecontroller = context.watch<ControllerPreference>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themecontroller.isdarrk ? DarkTheme.theme : LightTheme.theme,
      home: ApiExamplePage(),
    );
  }
}
