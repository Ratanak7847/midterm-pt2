import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Menu',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.grey,
      ),
      home: const FoodMenuPage(),
    );
  }
}

class FoodItem {
  final String name;
  final double price;
  final IconData icon;
  bool isFavorite;

  FoodItem({
    required this.name,
    required this.price,
    required this.icon,
    this.isFavorite = false,
  });
}

class FoodMenuPage extends StatefulWidget {
  const FoodMenuPage({super.key});

  @override
  State<FoodMenuPage> createState() => _FoodMenuPageState();
}

class _FoodMenuPageState extends State<FoodMenuPage> {
  final List<FoodItem> foodItems = [
    FoodItem(name: 'Burger', price: 4.50, icon: Icons.lunch_dining),
    FoodItem(name: 'Pizza', price: 8.00, icon: Icons.local_pizza),
    FoodItem(name: 'Fried Rice', price: 3.75, icon: Icons.rice_bowl),
    FoodItem(name: 'Noodles', price: 4.00, icon: Icons.ramen_dining),
    FoodItem(name: 'Sushi', price: 9.50, icon: Icons.set_meal),
    FoodItem(name: 'Ice Cream', price: 2.50, icon: Icons.icecream),
    FoodItem(name: 'Coffee', price: 3.00, icon: Icons.coffee),
    FoodItem(name: 'Salad', price: 5.25, icon: Icons.eco),
    FoodItem(name: 'Donut', price: 1.99, icon: Icons.cookie),
    FoodItem(name: 'Steak', price: 12.00, icon: Icons.dinner_dining),
  ];

  void toggleFavorite(int index) {
    setState(() {
      foodItems[index].isFavorite = !foodItems[index].isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Food Menu',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        itemCount: foodItems.length,
        itemBuilder: (context, index) {
          final item = foodItems[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.black12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(item.icon, color: Colors.black),
              ),
              title: Text(
                item.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              subtitle: Text(
                'Price: \$${item.price.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.black87),
              ),
              trailing: IconButton(
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.black,
                ),
                onPressed: () => toggleFavorite(index),
              ),
            ),
          );
        },
      ),
    );
  }
}