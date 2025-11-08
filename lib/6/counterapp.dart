import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int counter = 0;
  Color color = Colors.black;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            counter.toString(),
            style: TextStyle(fontSize: 40, color: color),
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  setState(() {
                    counter++;
                    if (counter >= 10) {
                      color = Colors.green;
                    } else if (counter < 10 && counter > 0) {
                      color = Colors.black;
                    }
                  });
                },
                child: Text(
                  '+',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  setState(() {
                    counter--;
                    if (counter < 0) {
                      color = Colors.red;
                    } else if (counter < 10 && counter > 0) {
                      color = Colors.black;
                    }
                  });
                },
                child: Text(
                  '-',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
