import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {"name": "T-Shirt", "price": 499.0, "image": "assets/images/tshirt.png"},
      {"name": "Jeans", "price": 999.0, "image": "assets/images/jeans.png"},
      {"name": "Sneakers", "price": 1999.0, "image": "assets/images/shoes.png"},
      {"name": "Shirt", "price": 1499.0, "image": "assets/images/shirt.png"},
      {"name": "Watch", "price": 2999.0, "image": "assets/images/watch.jpg"},
      {"name": "Women Bag", "price": 2999.0, "image": "assets/images/women_bag.jpg"},
      {"name": "Women Dress", "price": 2999.0, "image": "assets/images/women_dress.jpg"},
      {"name": "Sunglasses", "price": 2999.0, "image": "assets/images/sunglasses.jpg"},
      {"name": "Kids Shoes", "price": 2999.0, "image": "assets/images/kids_shoes.jpg"},
      {"name": "Formal Shoes", "price": 2999.0, "image": "assets/images/formal_shoes.jpg"},
      {"name": "Kids Shirt", "price": 2999.0, "image": "assets/images/kids_shirt.jpg"},

    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 5,
          child: ListTile(
            leading: Image.asset(product["image"]as String, width: 50),
            title: Text(product["name"] as String),
            subtitle: Text("Price: ₹${product["price"]}"),
            trailing: ElevatedButton(
              onPressed: () {
                _showProductBottomSheet(context, product);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
              ),
              child: const Text("Add"),
            ),
          ),
        );
      },
    );
  }

  // 🔽 Updated Bottom Sheet
  void _showProductBottomSheet(BuildContext context, Map<String, dynamic> product) {
    String selectedSize = 'M';
    int quantity = 1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Wrap(
                children: [
                  Center(
                    child: Container(
                      height: 5,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Image.asset(product["image"]!, height: 140),
                  ),
                  const SizedBox(height: 15),
                  Center(
                    child: Text(
                      product["name"]!,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Center(
                    child: Text(
                      "Price: ₹${product["price"]}",
                      style: const TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // 🧍 Size Selector
                  const Text("Select Size", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ["S", "M", "L", "XL"].map((size) {
                      final isSelected = size == selectedSize;
                      return ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        onSelected: (_) => setState(() => selectedSize = size),
                        selectedColor: Colors.pinkAccent,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 25),

                  // 🔢 Quantity Selector
                  const Text("Quantity", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity > 1) setState(() => quantity--);
                        },
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        "$quantity",
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        onPressed: () => setState(() => quantity++),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // 🛒 Add to Cart Button
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final cart = Provider.of<CartProvider>(context, listen: false);

                        for (int i = 0; i < quantity; i++) {
                          cart.addItem(
                            product["name"]!,
                            product["price"],
                            product["image"]!,
                          );
                        }

                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${product["name"]} ($selectedSize × $quantity) added to cart!",
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: const Text("Add to Cart"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
