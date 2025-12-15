import 'package:flutter/material.dart';
import 'package:uts/home/pages/review_page.dart';
import 'package:uts/theme/colors.dart';

class DetailInfoSection extends StatelessWidget {
  final String nama;
  final String harga;
  final String deskripsi;


  const DetailInfoSection({
    super.key,
    required this.nama,
    required this.harga,
    required this.deskripsi,
  });


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          harga,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          nama,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        const SizedBox(height: 8),
        const SizedBox(height: 15),
        Text(
          deskripsi,
          style: const TextStyle(color: Colors.grey, height: 1.5),
        ),
      ],
    );
  }
}
