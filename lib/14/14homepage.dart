import 'package:flutter/material.dart';
import 'package:flutter_course/10/theme_provider.dart';

import 'package:flutter_course/14test/theme.dart';

import 'package:provider/provider.dart';

class homepage14 extends StatefulWidget {
  const homepage14({super.key});

  @override
  State<homepage14> createState() => _homepage14State();
}

class _homepage14State extends State<homepage14> {
  @override
  Widget build(BuildContext context) {
    final themecontroller = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('State Management'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              themecontroller.toggleTheme();
            },
            icon: Icon(
              themecontroller.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              themecontroller.value.toString(),
              style: themecontroller.isDark
                  ? LightTheme.theme.textTheme.titleLarge
                  : DarkTheme.theme.textTheme.titleLarge,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                themecontroller.upgrad();
              },
              child: Text(
                'Add',
                style: themecontroller.isDark
                    ? LightTheme.theme.textTheme.titleLarge
                    : DarkTheme.theme.textTheme.titleLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
