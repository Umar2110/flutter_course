import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/data.dart';
import 'package:provider/provider.dart';

class DataShowing extends StatelessWidget {
  const DataShowing({super.key});

  @override
  Widget build(BuildContext context) {
    final themecontroller = context.watch<ControllerPreference>();
    final data = context.watch<Info>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Showing LIsts'),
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
            Card(
              child: Container(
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
            ),
          ],
        ),
      ),
    );
  }
}
