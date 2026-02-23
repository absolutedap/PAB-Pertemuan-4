import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Total: Rp ${cart.totalPrice.toStringAsFixed(0)}',
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration:
                    const InputDecoration(labelText: 'Name'),
                    validator: (value) =>
                    value!.isEmpty
                        ? 'Enter your name'
                        : null,
                  ),
                  TextFormField(
                    controller: addressController,
                    decoration:
                    const InputDecoration(
                        labelText: 'Address'),
                    validator: (value) =>
                    value!.isEmpty
                        ? 'Enter your address'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!
                          .validate()) {
                        cart.clear();
                        showDialog(
                          context: context,
                          builder: (_) =>
                              AlertDialog(
                                title:
                                const Text('Success'),
                                content:
                                const Text(
                                    'Order placed!'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(
                                          context);
                                      Navigator.pop(
                                          context);
                                    },
                                    child:
                                    const Text('OK'),
                                  )
                                ],
                              ),
                        );
                      }
                    },
                    child: const Text('Place Order'),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}