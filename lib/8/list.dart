import 'package:flutter/material.dart';
import 'package:flutter_course/8/infocard.dart';

class List extends StatelessWidget {
  const List({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("List Page"))),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Infocard(
                    title: 'Umar Khan',
                    subtitle: "Software Developers",
                    anIcon: Icon(Icons.person),
                  ),
                  Infocard(
                    title: 'Email',
                    subtitle: "umikhanllc@gmail.com",
                    anIcon: Icon(Icons.email),
                  ),
                  Infocard(
                    title: 'Contact',
                    subtitle: "03359705798",
                    anIcon: Icon(Icons.phone),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
