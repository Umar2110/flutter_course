import 'package:flutter/material.dart';
import 'package:flutter_course/7/detailspage.dart';

import 'package:flutter_course/7/homepag.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("main build Called");
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        '/': (context) => Homepag(),
        '/details': (context) => Detailspage(),
      },
    );
  }
}
