import 'package:flutter/material.dart';

class Challange2 extends StatelessWidget {
  const Challange2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(flex: 1, child: box(Colors.red, "1")),
                Expanded(flex: 2, child: box(Colors.blueAccent, "2")),
                Expanded(flex: 1, child: box(Colors.green, "3")),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(flex: 3, child: box(Colors.yellow, "1")),

                Expanded(flex: 1, child: box(Colors.purple, "3")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Container box(Color color, String text) {
  return Container(
    margin: EdgeInsets.all(5),
    height: 80,
    color: color,
    child: Center(
      child: Text(text, style: TextStyle(color: Colors.black, fontSize: 20)),
    ),
  );
}
