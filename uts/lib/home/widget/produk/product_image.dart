import 'dart:io';
import 'package:flutter/material.dart';
import 'package:uts/data/models/product_model.dart';

class ProductImage extends StatelessWidget {
  final ProductModel product;
  const ProductImage({super.key, required this.product});

  Widget buildProductImage(String imagePath) {
    if (imagePath.startsWith('http')) {
      return Image.network(imagePath, fit: BoxFit.cover);
    } else if (imagePath.startsWith('/')) {
      return Image.file(File(imagePath), fit: BoxFit.cover);
    } else {
      return Image.asset(imagePath, fit: BoxFit.cover);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
          ),
        ),
        Positioned.fill(
          child: Center(
            child: ClipOval(
              child: SizedBox(
                height: 80,
                width: 80,
                child: buildProductImage(product.image),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
