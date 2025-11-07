import 'package:flutter/material.dart';

class Counterbox extends StatefulWidget {
  const Counterbox({super.key});

  @override
  State<Counterbox> createState() => _CounterboxState();
}

class _CounterboxState extends State<Counterbox> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    print("Counter box build called");
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          counter.toString(),
          style: TextStyle(fontSize: 20, color: Colors.deepPurple),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          child: Text('Increment'),
        ),
      ],
    );
  }
}
