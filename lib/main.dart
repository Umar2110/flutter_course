import 'package:flutter/material.dart';
import 'package:flutter_course/10/home_page.dart';
import 'package:flutter_course/10/theme_provider.dart';

import 'package:provider/provider.dart';
import '10/themes.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      home: HomePage(),

      debugShowCheckedModeBanner: false,
      theme: themeController.isDark ? LightTheme.theme : DarkTheme.theme,
    );
  }
}
