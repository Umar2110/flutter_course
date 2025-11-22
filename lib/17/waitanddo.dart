import 'package:flutter/material.dart';

class Waitanddo extends StatelessWidget {
  const Waitanddo({super.key});

  get func1 async {
    return Text("Hello from func1");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(func1().toString())],
        ),
      ),
    );
  }
}
