import 'package:flutter/material.dart';

class Challange extends StatelessWidget {
  const Challange({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: box(Colors.red, '1')),
                Expanded(child: box(Colors.green, '2')),
                Expanded(child: box(Colors.blue, '3')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(flex: 1, child: box(Colors.cyan, '4')),
                Flexible(flex: 1, child: box(Colors.amber, '5')),
                Flexible(flex: 1, child: box(Colors.green, '6')),
              ],
            ),
            Text(
              'Umar Khan',
              style: TextStyle(
                fontSize: 30,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget box(Color color, String text) {
  return Container(
    alignment: Alignment.center,
    margin: EdgeInsets.all(10),

    height: 100,
    color: color,
    child: Text(text, style: TextStyle(fontSize: 20, color: Colors.black)),
  );
}
