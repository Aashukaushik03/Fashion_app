import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';

class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({super.key, required this.category});

  final Map<String, List<Map<String, dynamic>>> fashionItems = {
    "Men": [
      {"name": "Black Shirt", "price": 1299, "img": "assets/images/men2.jpg"},
      {"name": "Casual Shirt", "price": 799, "img": "assets/images/men3.jpg"},
    ],
    "Women": [
      {"name": "Floral Dress", "price": 999, "img": "assets/images/women2.jpg"},
      {"name": "Dress", "price": 1099, "img": "assets/images/women_dress.png"},
    ],
    "Shoes": [
      {"name": "Sneakers", "price": 1599, "img": "assets/images/shoes.png"},
      {"name": "Heels", "price": 1399, "img": "assets/images/formal_shoes.jpg"},
    ],
    "Accessories": [
      {"name": "Sunglasses", "price": 499, "img": "assets/images/sunglasses.jpg"},
      {"name": "Watch", "price": 899, "img": "assets/images/accessories3.jpg"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final items = fashionItems[category] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        backgroundColor: Colors.blueAccent,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(item["img"]!, fit: BoxFit.cover),
                ),
                const SizedBox(height: 8),
                Text(item["name"]!,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                Text("₹${item["price"]}",
                    style: const TextStyle(color: Colors.blueAccent)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Provider.of<CartProvider>(context, listen: false)
                        .addItem(item["name"]!, item["price"], item["img"]!);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${item["name"]} added to cart")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Add to Cart"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
