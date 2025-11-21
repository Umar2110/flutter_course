import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:flutter_course/15/counter_provider.dart';
import 'package:flutter_course/15/screen_B.dart';
import 'package:provider/provider.dart';

class ScreenA extends StatefulWidget {
  const ScreenA({super.key});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ControllerPreference>();
    final textThemeController = theme.isdarrk
        ? DarkTheme.theme
        : LightTheme.theme;
    final data = context.watch<CounterProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Screen A",
          style: textThemeController.textTheme.titleLarge,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              theme.togglingtheme();
            },
            icon: Icon(theme.isdarrk ? Icons.dark_mode : Icons.light_mode),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              data.count.toString(),
              style: textThemeController.textTheme.bodyLarge,
            ),

            SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                data.increament();
              },
              child: Hero(tag: "change", child: Icon(Icons.add)),
            ),

            AnimatedContainer(
              duration: Duration(seconds: 2),
              color: data.count < 5 ? Colors.green : Colors.red,
              height: data.count.toDouble() * 10,
              width: data.count.toDouble() * 10,
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Future.delayed(Duration(seconds: 0), () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScreenB()),
            );
          });
        },
        child: Icon(Icons.arrow_forward),
      ),
    );
  }
}
