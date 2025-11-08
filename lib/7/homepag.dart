import 'package:flutter/material.dart';

class Homepag extends StatefulWidget {
  const Homepag({super.key});

  @override
  State<Homepag> createState() => _HomepagState();
}

class _HomepagState extends State<Homepag> {
  String text = "Umar Khan";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Home Page'))),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(text, style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: 'Hello From home',
                );
                print(result);
                setState(() {
                  text = result.toString();
                });
              },
              child: Text('Details->', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
