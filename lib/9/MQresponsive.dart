import 'package:flutter/material.dart';

class Mqresponsive extends StatelessWidget {
  const Mqresponsive({super.key});

  @override
  Widget build(BuildContext context) {
    var screenwidth = MediaQuery.of(context).size.width;
    var screenheight = MediaQuery.of(context).size.height;
    var screentextt = MediaQuery.of(context).textScaleFactor;
    print("Screen Text : $screentextt");
    print("Screen Height : $screenheight");
    print("SCreen Width : $screenwidth");

    return Scaffold(
      appBar: AppBar(title: Text('Responsive Tab'), centerTitle: true),
      body: Center(
        child: Container(
          width: screenwidth * 0.8,
          height: screenheight * 0.3,
          color: Colors.blue,
          child: Center(
            child: Text(
              'Responsiv Lesson 9',

              style: TextStyle(
                fontSize: screenwidth * 0.05,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
