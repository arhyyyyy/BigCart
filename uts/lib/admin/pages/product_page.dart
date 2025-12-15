import 'package:flutter/material.dart';
import 'package:uts/data/models/product_data.dart';
import 'package:uts/data/models/product_model.dart';
import 'package:uts/theme/colors.dart';

class AdminProductsPage extends StatelessWidget {
  const AdminProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> products = ProductData.allProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Semua Produk"),
        backgroundColor: AppColors.primary,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey.shade100,
                child: ClipOval(
                  child: Image.asset(
                    p.image,
                    height: 55,
                    width: 55,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              title: Text(
                p.name,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                "${p.price} • ${p.unit}",
                style: const TextStyle(color: Colors.black54),
              ),
              trailing: Icon(Icons.arrow_forward_ios,
                  color: Colors.grey.shade600, size: 18),
              onTap: () {
                // nanti bisa diarahkan ke halaman edit produk
              },
            ),
          );
        },
      ),
    );
  }
}
