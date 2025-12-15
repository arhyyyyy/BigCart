import 'package:flutter/material.dart';

class ProductCardAdmin extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onEdit, onDelete;

  const ProductCardAdmin({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(item["image"]),
          backgroundColor: Colors.green.shade50,
        ),
        title: Text(item["name"], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Rp ${item["price"].toStringAsFixed(0)}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit, color: Colors.orange), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
