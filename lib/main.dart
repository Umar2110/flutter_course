import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:flutter_course/15/counter_provider.dart';
import 'package:flutter_course/20/homescreen.dart';

import 'package:flutter_course/firebase_options.dart';

import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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
      home: Homesscreen(),
    );
  }
}
