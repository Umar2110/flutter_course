import 'package:flutter/material.dart';
import 'package:flutter_course/10/theme_provider.dart';
import 'package:flutter_course/14test/theme.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeProvider>(context);

    // int a = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
        actions: [
          IconButton(
            icon: Icon(
              themeController.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              themeController.toggleTheme();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Infocard(
              context,
              FontAwesomeIcons.instagram,
              Colors.pink,
              "Instagram",
              "Connect with us",
            ),
            Infocard(
              context,
              FontAwesomeIcons.github,
              Colors.white,
              "Github",
              "Read us",
            ),
            Infocard(
              context,
              Icons.mail_outline_sharp,
              Colors.white,
              "Email",
              "Contact us",
            ),
          ],
        ),
      ),
    );
  }
}

Widget Infocard(
  BuildContext context,
  icon,
  Color color,
  String name,
  String slogan,
) {
  double screewidth = MediaQuery.of(context).size.width;

  return InkWell(
    onLongPress: () {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(name)));
    },
    onDoubleTap: () {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Double Taped')));
    },
    child: Container(
      margin: EdgeInsets.only(bottom: 5, top: 5),
      height: 70,
      width: screewidth * 0.9,
      decoration: BoxDecoration(
        color: DarkTheme.theme.primaryColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Expanded(
        child: ElevatedButton(
          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(icon, color: color, size: 40),
              ),

              Column(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(top: 10, bottom: 0),
                    child: Text(name, style: TextStyle(fontSize: 25)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 0, top: 0),
                    child: Text(slogan, style: TextStyle(fontSize: 15)),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(left: 40),
                child: Icon(Icons.info),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
