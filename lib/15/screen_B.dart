import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:flutter_course/15/counter_provider.dart';
import 'package:provider/provider.dart';
import 'screen_A.dart';

class ScreenB extends StatelessWidget {
  const ScreenB({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.read<ControllerPreference>();
    final textThemeController = theme.isdarrk
        ? DarkTheme.theme
        : LightTheme.theme;

    final data = context.watch<CounterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Screen B"),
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
              onPressed: () => data.deacreament(),
              child: Icon(Icons.remove),
            ),

            ElevatedButton(
              onPressed: () {
                data.reset();
              },
              child: Icon(Icons.restart_alt_rounded),
            ),

            AnimatedContainer(
              duration: Duration(seconds: 2),
              height: data.count.toDouble() * 10,
              width: data.count.toDouble() * 10,
              color: data.count < 7 ? Colors.green : Colors.red,
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ScreenA()),
          );
        },
        child: Icon(Icons.arrow_back),
      ),
    );
  }
}
