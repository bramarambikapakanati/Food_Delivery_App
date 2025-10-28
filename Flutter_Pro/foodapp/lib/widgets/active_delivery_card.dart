import 'package:flutter/material.dart';

class ActiveDelivery {
  final String restaurantName;
  final String customerName;
  final String destination;
  final String eta;

  ActiveDelivery({
    required this.restaurantName,
    required this.customerName,
    required this.destination,
    required this.eta,
  });
}

class ActiveDeliveryCard extends StatelessWidget {
  final ActiveDelivery delivery;

  const ActiveDeliveryCard({Key? key, required this.delivery}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(delivery.restaurantName),
        subtitle: Text(
          "Customer: ${delivery.customerName}\nDestination: ${delivery.destination}\nETA: ${delivery.eta}",
        ),
      ),
    );
  }
}
