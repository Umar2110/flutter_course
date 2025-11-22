import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/17/waitanddo.dart';
import 'package:provider/provider.dart';

class AsyncDemo extends StatefulWidget {
  const AsyncDemo({super.key});

  @override
  State<AsyncDemo> createState() => _AsyncDemoState();
}

Future<String>? user;

Future<String> loadusers() async {
  Text("Working");
  await Future.delayed(Duration(seconds: 3));
  return "Umar Khan";
}

class _AsyncDemoState extends State<AsyncDemo> {
  @override
  Widget build(BuildContext context) {
    final themecontroller = context.watch<ControllerPreference>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Async Tast"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              themecontroller.togglingtheme();
            },
            icon: Icon(
              themecontroller.isdarrk ? Icons.dark_mode : Icons.light_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FutureBuilder(
              future: user,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                if (snapshot.hasError) {
                  return Text("Error ${snapshot.error}");
                }
                if (snapshot.hasData) {
                  return Text(snapshot.data!);
                }

                return Text("Press to load data");
              },
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  user = loadusers();
                  Future.delayed(Duration(seconds: 2));
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Waitanddo()),
                  );
                });
              },
              child: Text("Press Me"),
            ),
          ],
        ),
      ),
    );
  }
}
