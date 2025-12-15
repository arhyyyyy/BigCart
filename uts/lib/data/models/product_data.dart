import 'package:flutter/material.dart';
import 'product_model.dart';
import '../../theme/colors.dart';

class ProductData {
  // Semua produk
  static List<ProductModel> allProducts = [
    ...getProductsByCategory('Buah'),
    ...getProductsByCategory('Sayur'),
    ...getProductsByCategory('Minuman'),
    ...getProductsByCategory('Kebutuhan Pokok'),
    ...getProductsByCategory('Minyak Goreng'),
    ...getProductsByCategory('Peralatan Rumah Tangga'),
    ...getProductsByCategory('Perlengkapan Bayi'),
  ];

  static List<ProductModel> getProductsByCategory(String category) {
    const loremText =
        'Produk berkualitas tinggi untuk kebutuhan harian Anda. Segar, higienis, dan siap dikirim ke rumah Anda.';

    switch (category) {
      case 'Buah':
        return [
          ProductModel(
            id: '1',
            name: 'Persik Segar',
            price: 'Rp 25.000',
            unit: '1 lusin',
            image: 'images/Peach.png',
            description: loremText,
            isNew: true,
          ),
          ProductModel(
            id: '2',
            name: 'Apel Merah',
            price: 'Rp 30.000',
            unit: '2 kg',
            image: 'images/Apel.png',
            description: loremText,
            isNew: true,
          ),
          ProductModel(
            id: '3',
            name: 'Alpukat',
            price: 'Rp 28.000',
            unit: '1 kg',
            image: 'images/Alvokat.png',
            description: loremText,
            isNew: true,
          ),
          ProductModel(
            id: '4',
            name: 'Lemon Segar',
            price: 'Rp 20.000',
            unit: '1 kg',
            image: 'images/Lemon.png',
            description: loremText,
            isNew: true,
          ),
        ];

      case 'Sayur':
        return [
          ProductModel(
            id: '5',
            name: 'Tomat Merah',
            price: 'Rp 10.000',
            unit: '1 kg',
            image: 'images/Tomat.png',
            description: loremText,
            isNew: false,
          ),
          ProductModel(
            id: '6',
            name: 'Brokoli Segar',
            price: 'Rp 15.000',
            unit: '1 kg',
            image: 'images/broccoli.png',
            description: loremText,
            discount: 5, 
            isNew: true,
          ),
          ProductModel(
            id: '7',
            name: 'Pakcoy Hijau',
            price: 'Rp 8.000',
            unit: '1 ikat',
            image: 'images/pakcoy.png',
            description: loremText,
            isNew: true,
          ),
          ProductModel(
            id: '8',
            name: 'Wortel Segar',
            price: 'Rp 12.000',
            unit: '1 kg',
            image: 'images/wortel.png',
            description: loremText,
            isNew: true,
          ),
        ];

      case 'Minuman':
        return [
          ProductModel(
            id: '9',
            name: 'Jus Jeruk',
            price: 'Rp 10.000',
            unit: '1 L',
            image: 'images/OrangeJuice.png',
            description: loremText,
            isNew: false,
          ),
          ProductModel(
            id: '10',
            name: 'Jus Semangka',
            price: 'Rp 10.000',
            unit: '1 L',
            image: 'images/watermelonjuice.png',
            description: loremText,
            isNew: false,
          ),
        ];

      case 'Kebutuhan Pokok':
        return [
          ProductModel(
            id: '11',
            name: 'Shampo',
            price: 'Rp 18.000',
            unit: '250 ml',
            image: 'images/shampoo.png',
            description: loremText,
            isNew: false,
          ),
          ProductModel(
            id: '12',
            name: 'Sabun Mandi',
            price: 'Rp 5.000',
            unit: '1 pcs',
            image: 'images/soap.png',
            description: loremText,
            isNew: false,
          ),
        ];

      case 'Minyak Goreng':
        return [
          ProductModel(
            id: '13',
            name: 'Minyak Fortune',
            price: 'Rp 28.000',
            unit: '1 L',
            image: 'images/minyakgoreng.png',
            description: loremText,
            isNew: false,
          ),
          ProductModel(
            id: '14',
            name: 'Minyak Sania',
            price: 'Rp 26.000',
            unit: '1 L',
            image: 'images/minyakgoreng2.png',
            description: loremText,
            isNew: false,
            discount: 20,
          ),
        ];

      case 'Peralatan Rumah Tangga':
        return [
          ProductModel(
            id: '15',
            name: 'AC Dingin',
            price: 'Rp 3.000.000',
            unit: '1 Unit',
            image: 'images/AC.png',
            description: loremText,
            isNew: false,
            discount: 55,
          ),
          ProductModel(
            id: '16',
            name: 'Rice Cooker',
            price: 'Rp 450.000',
            unit: '1 Unit',
            image: 'images/ricecooker.png',
            description: loremText,
            isNew: false,
          ),
        ];

      case 'Perlengkapan Bayi':
        return [
          ProductModel(
            id: '17',
            name: 'Popok Bayi',
            price: 'Rp 50.000',
            unit: '1 pak',
            image: 'images/popok.png',
            description: loremText,
            isNew: false,
          ),
          ProductModel(
            id: '18',
            name: 'Susu Formula',
            price: 'Rp 120.000',
            unit: '600 ml',
            image: 'images/susu.png',
            description: loremText,
            isNew: false,
          ),
        ];

      default:
        return [];
    }
  }
}
