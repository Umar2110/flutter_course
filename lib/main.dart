import 'package:flutter/material.dart';
import 'package:flutter_course/2/CounterBox.dart';
import 'package:flutter_course/2/StaticGreeting.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("main build Called");
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Staticgreeting(name: 'Umar'),
              Counterbox(),
            ],
          ),
        ),
      ),
    );
  }
}
