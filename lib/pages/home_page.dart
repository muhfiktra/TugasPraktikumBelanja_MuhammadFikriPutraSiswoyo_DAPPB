import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  List<Item> get items => const [
    Item(
      name: 'Sabun Mandi',
      price: 5000,
      image: 'assets/images/sabun.jpg',
      stock: 20,
      rating: 4.5,
    ),
    Item(
      name: 'Shampoo',
      price: 12000,
      image: 'assets/images/shampoo.jpg',
      stock: 15,
      rating: 4.7,
    ),
    Item(
      name: 'Pasta Gigi',
      price: 8000,
      image: 'assets/images/pasta_gigi.jpg',
      stock: 30,
      rating: 4.3,
    ),
    Item(
      name: 'Minyak Goreng',
      price: 18000,
      image: 'assets/images/minyak.jpg',
      stock: 10,
      rating: 4.6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikasi Belanja'), centerTitle: true),
      body: Column(
        children: [
          // ===== GRID PRODUK =====
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  elevation: 3,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/item', arguments: item);
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.asset(
                            item.image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text('Rp ${item.price}'),
                              Text('Stok: ${item.stock}'),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 16,
                                    color: Colors.amber,
                                  ),
                                  Text(item.rating.toString()),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ===== FOOTER =====
          Container(
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            color: Colors.blue.shade50,
            child: const Text(
              'Nama Mahasiswa – NIM',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
