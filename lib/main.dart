import 'package:flutter/material.dart';

import 'package:flutter_course/10/theme_provider.dart';

import 'package:flutter_course/14/14homepage.dart';

import 'package:provider/provider.dart';
import '10/themes.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => ThemeProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      home: homepage14(),

      debugShowCheckedModeBanner: false,
      theme: themeController.isDark ? LightTheme.theme : DarkTheme.theme,
    );
  }
}
