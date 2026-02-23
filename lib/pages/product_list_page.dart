import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/cart_model.dart';
import 'cart_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  String searchQuery = '';
  String selectedCategory = 'All';

  final List<Product> products = [
    Product(id: '1', name: 'Laptop Gaming', price: 15000000, emoji: '💻', description: 'High performance', category: 'Electronics'),
    Product(id: '2', name: 'Smartphone', price: 8000000, emoji: '📱', description: 'Latest phone', category: 'Electronics'),
    Product(id: '3', name: 'Headphones', price: 1500000, emoji: '🎧', description: 'Noise cancelling', category: 'Accessories'),
    Product(id: '4', name: 'Smart Watch', price: 3000000, emoji: '⌚', description: 'Health tracking', category: 'Accessories'),
    Product(id: '5', name: 'Keyboard Mechanical', price: 900000, emoji: '⌨️', description: 'RGB Keyboard', category: 'Accessories'),
    Product(id: '6', name: 'Mouse Gaming', price: 500000, emoji: '🖱️', description: 'High DPI Mouse', category: 'Accessories'),
    Product(id: '7', name: 'Tablet', price: 6000000, emoji: '📲', description: 'Portable device', category: 'Electronics'),
    Product(id: '8', name: 'Speaker Bluetooth', price: 750000, emoji: '🔊', description: 'Wireless speaker', category: 'Accessories'),
    Product(id: '9', name: 'Monitor 24"', price: 2500000, emoji: '🖥️', description: 'Full HD Monitor', category: 'Electronics'),
    Product(id: '10', name: 'Power Bank', price: 300000, emoji: '🔋', description: 'Fast charging', category: 'Accessories'),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((product) {
      final matchSearch = product.name
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      final matchCategory =
          selectedCategory == 'All' ||
              product.category == selectedCategory;

      return matchSearch && matchCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          Consumer<CartModel>(
            builder: (_, cart, __) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CartPage()));
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 9,
                        backgroundColor: Colors.red,
                        child: Text(
                          '${cart.itemCount}',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder()),
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: DropdownButtonFormField(
              value: selectedCategory,
              items: const [
                DropdownMenuItem(value: 'All', child: Text('All')),
                DropdownMenuItem(value: 'Electronics', child: Text('Electronics')),
                DropdownMenuItem(value: 'Accessories', child: Text('Accessories')),
              ],
              onChanged: (value) {
                setState(() => selectedCategory = value!);
              },
              decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Category'),
            ),
          ),
Expanded(
  child: ListView.builder(
    padding: const EdgeInsets.all(10),
    itemCount: filtered.length,
    itemBuilder: (_, index) {
      final product = filtered[index];

      return Card(
        elevation: 3,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Emoji Produk
              Text(
                product.emoji,
                style: const TextStyle(fontSize: 40),
              ),

              const SizedBox(width: 15),

              // Info Produk
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      product.description,
                      style: const TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rp ${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // Tombol Add
              ElevatedButton(
                onPressed: () {
                  context.read<CartModel>().addItem(product);
                },
                child: const Text("Add"),
              )
            ],
          ),
        ),
      );
    },
  ),
)
        ],
      ),
    );
  }
}