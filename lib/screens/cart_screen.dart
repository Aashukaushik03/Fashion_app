import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String selectedPayment = "Razorpay";

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart 🛍️'),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: items.isEmpty
          ? const Center(
        child: Text(
          '🛒 Your cart is empty!',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        item.image,
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(item.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(
                      '₹${item.price}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        cart.removeItem(item.name);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                            Text('${item.name} removed from cart'),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          // 🧾 Payment Section
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(16)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🧾 Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total:',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '₹${cart.totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // 💳 Payment Options
                const Text(
                  "Select Payment Method:",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Column(
                  children: [
                    RadioListTile<String>(
                      title: const Text("Razorpay"),
                      value: "Razorpay",
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() => selectedPayment = value!);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text("Paytm"),
                      value: "Paytm",
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() => selectedPayment = value!);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text("Google Pay"),
                      value: "Google Pay",
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() => selectedPayment = value!);
                      },
                    ),
                    RadioListTile<String>(
                      title: const Text("Cash on Delivery (COD)"),
                      value: "COD",
                      groupValue: selectedPayment,
                      onChanged: (value) {
                        setState(() => selectedPayment = value!);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // 🧾 Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          padding:
                          const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("✅ Order placed using $selectedPayment!"),
                              duration: const Duration(seconds: 2),
                            ),
                          );

                          cart.clearCart();

                          // ✅ Redirect to Home after short delay
                          Future.delayed(const Duration(seconds: 0), () {
                            Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                          });
                        },

                        child: const Text(
                          'Place Order',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding:
                          const EdgeInsets.symmetric(vertical: 14),
                          side:
                          const BorderSide(color: Colors.pinkAccent),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => cart.clearCart(),
                        child: const Text(
                          'Clear Cart',
                          style: TextStyle(
                              fontSize: 18, color: Colors.pinkAccent),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
