import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> orders = const [
    {"id": "ORD123", "item": "Pizza", "status": "Preparing"},
    {"id": "ORD124", "item": "Burger", "status": "On the way"},
    {"id": "ORD125", "item": "Sushi", "status": "Delivered"},
  ];

  Color _statusColor(String status) {
    if (status == "Preparing") return Colors.orange;
    if (status == "On the way") return Colors.blue;
    if (status == "Delivered") return Colors.green;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Tracking"), backgroundColor: Colors.blueAccent),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          var order = orders[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.local_shipping, color: _statusColor(order["status"]!), size: 36),
              title: Text(order["item"]!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text("Order ID: ${order["id"]}\nStatus: ${order["status"]}"),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
