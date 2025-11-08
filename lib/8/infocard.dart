import 'package:flutter/material.dart';

class Infocard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Icon anIcon;
  const Infocard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.anIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(20),
      ),
      height: 75,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          anIcon,
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 20, color: Colors.black87),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 15,
                      color: const Color.fromARGB(221, 46, 46, 46),
                    ),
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
