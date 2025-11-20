import 'package:flutter/material.dart';

import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/data.dart';

import 'package:flutter_course/14test/page.dart';
import 'package:flutter_course/14test/theme.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Info()),
        ChangeNotifierProvider(create: (_) => ControllerPreference()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ControllerPreference>(context);
    return MaterialApp(
      home: Test(),

      debugShowCheckedModeBanner: false,
      theme: themeController.isdarrk ? DarkTheme.theme : LightTheme.theme,
    );
  }
}
