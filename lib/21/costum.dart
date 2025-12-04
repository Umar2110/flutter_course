import 'package:flutter/material.dart';

class Costum extends StatefulWidget {
  const Costum({super.key});

  @override
  State<Costum> createState() => _CostumState();
}

class _CostumState extends State<Costum> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Card Example')),
      body: ListView(
        children: [
          DribbbleCard(title: 'Beautiful Design', subtitle: 'by John Doe'),
          DribbbleCard(title: 'Creative Work', subtitle: 'by Jane Smith'),
        ],
      ),
    );
  }
}

class DribbbleCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const DribbbleCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => print("Card Tapped"),
      child: Container(
        margin: EdgeInsets.all(16),
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),

          // 🔵 Gradient Background
          gradient: LinearGradient(
            colors: [Color(0xFF6D5DF6), Color.fromARGB(255, 219, 95, 95)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),

          // 🔵 Shadow to lift card
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.35),
              blurRadius: 20,
              offset: Offset(0, 12),
            ),
          ],
        ),

        // Content
        child: Stack(
          children: [
            // Image Positioned at bottom right
            Positioned(
              bottom: 0,
              right: 0,
              child: ClipRRect(borderRadius: BorderRadius.circular(20)),
            ),

            // Text content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
