import 'package:flutter/material.dart';

class Detailspage extends StatelessWidget {
  Detailspage({super.key});

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Details Page'))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(data, style: TextStyle(fontSize: 20)),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "hi from detailspage");
              },
              child: Text('Back', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
