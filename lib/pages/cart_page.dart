import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import 'checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Cart is Empty'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (_, index) {
                final item = cart.items[index];
                return ListTile(
                  leading: Text(item.product.emoji,
                      style:
                      const TextStyle(fontSize: 30)),
                  title: Text(item.product.name),
                  subtitle: Text(
                      'Rp ${item.totalPrice.toStringAsFixed(0)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          cart.decreaseQuantity(
                              item.product.id);
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      Text('${item.quantity}'),
                      IconButton(
                        onPressed: () {
                          cart.increaseQuantity(
                              item.product.id);
                        },
                        icon: const Icon(Icons.add),
                      ),
                      IconButton(
                        onPressed: () {
                          cart.removeItem(
                              item.product.id);
                        },
                        icon: const Icon(Icons.delete,
                            color: Colors.red),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Total: Rp ${cart.totalPrice.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                            const CheckoutPage()));
                  },
                  child: const Text('Checkout'),
                ),
                TextButton(
                  onPressed: () => cart.clear(),
                  child: const Text('Clear Cart'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}