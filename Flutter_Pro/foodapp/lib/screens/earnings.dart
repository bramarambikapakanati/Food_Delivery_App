
import 'package:flutter/material.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final totalEarnings = 256.75;
    final deliveriesCompleted = 12;

    return Scaffold(
      appBar: AppBar(title: const Text("Earnings")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Total Earnings: \$${totalEarnings.toStringAsFixed(2)}"),
            const SizedBox(height: 20),
            Text("Deliveries Completed: $deliveriesCompleted"),
          ],
        ),
      ),
    );
  }
}
