import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> cartItems = const [
    {"name": "Apple", "price": 2.5, "quantity": 2},
    {"name": "Banana", "price": 1.2, "quantity": 5},
    {"name": "Orange", "price": 3.0, "quantity": 3},
  ];

  @override
  Widget build(BuildContext context) {
    double total = cartItems.fold(
        0, (sum, item) => sum + item["price"] * item["quantity"]);

    return Scaffold(
      appBar: AppBar(title: const Text("Cart"), backgroundColor: Colors.blueAccent),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                var item = cartItems[index];
                return ListTile(
                  title: Text(item["name"]),
                  subtitle: Text("Qty: ${item["quantity"]}"),
                  trailing: Text("\$${(item["price"] * item["quantity"]).toStringAsFixed(2)}"),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total: \$${total.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                  child: const Text("Checkout", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
