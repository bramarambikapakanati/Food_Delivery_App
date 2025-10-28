import 'package:flutter/material.dart';
import 'package:foodapp/screens/product%20detail.dart';

class RestaurantMenuScreen extends StatelessWidget {
  final String restaurantName;
  final List<Map<String, dynamic>> menuItems;

  const RestaurantMenuScreen({
    Key? key,
    required this.restaurantName,
    required this.menuItems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(restaurantName)),
      body: ListView(
        children: menuItems.map((item) {
          return ListTile(
            title: Text(item['name']),
            trailing: Text("\$${item['price']}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(
                    name: item['name'],
                    description: item['description'],
                    price: item['price'],
                    imageUrl: item['image'],
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
