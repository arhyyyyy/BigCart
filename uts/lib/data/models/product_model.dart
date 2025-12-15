class ProductModel {
  final String id;
  final String name;
  final String image;
  final String price;
  final String unit;
  final String description;
  final bool isNew;
  final double? discount;
  final String? category;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.unit,
    required this.description,
    required this.isNew,
    this.discount,
    this.category,
  });
}
