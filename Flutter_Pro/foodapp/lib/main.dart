import 'package:flutter/material.dart';
import 'package:foodapp/screens/Homescreen.dart';


void main() {
  runApp(const FoodDeliveryDriverApp());
}

class FoodDeliveryDriverApp extends StatelessWidget {
  const FoodDeliveryDriverApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery Driver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      
      ),
      home: const HomeScreen(),
    );
  }
}
