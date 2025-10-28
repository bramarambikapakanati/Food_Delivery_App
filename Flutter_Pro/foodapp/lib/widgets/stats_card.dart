import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final String value;
  final String label;

  const StatsCard({Key? key, required this.value, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),          // space inside the box
      decoration: BoxDecoration(
        color: Colors.white,                 // white background
        borderRadius: BorderRadius.circular(12),  // rounded corners
        boxShadow: [                        // shadow around the box
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,                          // big main value
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),              // small space
          Text(
            label,                          // smaller label text
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}