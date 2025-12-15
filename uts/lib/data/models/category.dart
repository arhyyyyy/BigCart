// lib/home/data/category_data.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

final List<Map<String, dynamic>> categories = [
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.leaf, color: color, size: 25),
    'title': 'Sayur',
    'color': Colors.green,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.appleWhole, color: color, size: 25),
    'title': 'Buah',
    'color': Colors.redAccent,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.mugSaucer, color: color, size: 25),
    'title': 'Minuman',
    'color': Colors.orange,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.basketShopping, color: color, size: 25),
    'title': 'KebutuhanPokok',
    'color': Colors.blue,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.bottleDroplet, color: color, size: 25),
    'title': 'Minyak Goreng',
    'color': Colors.purple,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.houseChimney, color: color, size: 25),
    'title': 'Peralatan Rumah Tangga',
    'color': Colors.teal,
  },
  {
    'icon': (Color color) => Icon(FontAwesomeIcons.baby, color: color, size: 25),
    'title': 'Perlengkapan Bayi',
    'color': Colors.lightBlue,
  },
];
