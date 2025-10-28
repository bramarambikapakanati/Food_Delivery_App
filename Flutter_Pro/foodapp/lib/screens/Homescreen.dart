import 'package:flutter/material.dart';
import 'package:foodapp/screens/earnings.dart';
import 'package:foodapp/screens/profile.dart';

import 'package:foodapp/widgets/active_delivery_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;



 List  screens=[Sample(), EarningsScreen(), ProfileScreen()];

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("QuickBite Driver")),
      body:screens[_selectedTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.delivery_dining), label: "Deliveries"),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: "Earnings"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}


class Sample extends StatefulWidget {
  const Sample({super.key});

  @override
  State<Sample> createState() => _SampleState();
}

class _SampleState extends State<Sample> {

   final List<ActiveDelivery> deliveries = [
    ActiveDelivery(
      restaurantName: "Sushi Zen",
      customerName: "Alex Johnson",
      destination: "23 Pine Street",
      eta: "15 min",
    ),
    ActiveDelivery(
      restaurantName: "Burger Haven",
      customerName: "Mia Evans",
      destination: "45 Elm Avenue",
      eta: "25 min",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return  ListView(
              children: deliveries.map((d) => ActiveDeliveryCard(delivery: d)).toList(),
            );
  }
}