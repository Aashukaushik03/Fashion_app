import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
// import '../models/cart_item.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryName;

  const CategoryProductsScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    // Example product data (you can expand this later)
    final Map<String, List<Map<String, dynamic>>> productsByCategory = {
      "Men": [
        {"name": "Casual Shirt", "price": 1299.0, "img": "assets/images/men1.jpg"},
        {"name": "Denim Jeans", "price": 1599.0, "img": "assets/images/men2.jpg"},
      ],
      "Women": [
        {"name": "Floral Dress", "price": 1899.0, "img": "assets/images/women1.jpg"},
        {"name": "Handbag", "price": 999.0, "img": "assets/images/women_bag.jpg"},
      ],
      "Kids": [
        {"name": "Kids T-Shirt", "price": 599.0, "img": "assets/images/kids1.jpg"},
        {"name": "Kids Shorts", "price": 499.0, "img": "assets/images/kids2.jpg"},
      ],
      "Shoes": [
        {"name": "Sneakers", "price": 2000.0, "img": "assets/images/shoes.png"},
        {"name": "Formal Shoes", "price": 1999.0, "img": "assets/images/formal_shoes.jpg"},
      ],
      "Accessories": [
        {"name": "Watch", "price": 1999.0, "img": "assets/images/accessories3.jpg"},
        {"name": "Sunglasses", "price": 899.0, "img": "assets/images/sunglasses.jpg"},
      ],
    };

    final products = productsByCategory[categoryName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('$categoryName Collection'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      item["img"]!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(item["name"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('₹${item["price"]}',
                          style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 6),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          cart.addItem(
                            item["name"]!,
                            item["price"],
                            item["img"]!,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${item["name"]} added to cart!'),
                            ),
                          );
                        },
                        child: const Text(
                          'Add to Cart',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
