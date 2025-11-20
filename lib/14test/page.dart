import 'package:flutter/material.dart';

import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/data.dart';
import 'package:flutter_course/14test/data_showing.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:provider/provider.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  @override
  Widget build(BuildContext context) {
    final themecontroller = Provider.of<ControllerPreference>(context);
    final controlvar = themecontroller.isdarrk
        ? DarkTheme.theme
        : LightTheme.theme;
    final data_controller = context.watch<Info>();
    final data = context.watch<Info>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Test -> State Mangement"),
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                data_controller.getdata("Gun");
              },

              child: Text("Add Data", style: controlvar.textTheme.titleLarge),
            ),
            ElevatedButton(
              onPressed: () {
                print(data.items.length);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DataShowing()),
                );
              },

              child: Text("Show Data", style: controlvar.textTheme.titleLarge),
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.green,
              child: ListView.builder(
                itemCount: data.items.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(data.items[index]));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
