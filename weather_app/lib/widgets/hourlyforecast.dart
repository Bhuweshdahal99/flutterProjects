import 'package:flutter/material.dart';

class HourlyForeCastItem extends StatelessWidget {
  final String hour;
  final IconData icon;
  final String number;
  const HourlyForeCastItem({
    super.key,
    required this.hour,
    required this.icon,
    required this.number,
  });

@override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: Container(
        width: 120,
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              hour,
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            Icon(icon, size: 40),
            const SizedBox(height: 7),
            Text(number, style: TextStyle(fontSize: 16, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
