import 'package:flutter/material.dart';

class Layoutbasic extends StatelessWidget {
  const Layoutbasic({super.key});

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
                box(Colors.red, '1'),
                box(Colors.green, '2'),
                box(Colors.blue, '3'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                box(Colors.cyan, '4'),
                box(Colors.amber, '5'),
                box(Colors.deepOrange, '6'),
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
    height: 80,
    width: 80,
    color: color,
    child: Text(text, style: TextStyle(fontSize: 20, color: Colors.black)),
  );
}
