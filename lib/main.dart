import 'package:flutter/material.dart';

import 'package:flutter_course/4/Challange2.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("main build Called");
    return MaterialApp(debugShowCheckedModeBanner: false, home: Challange2());
  }
}
