// Refactored modern AdminAddProductPage with theme & AppColors
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uts/data/models/product_data.dart';
import 'package:uts/data/models/product_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uts/theme/colors.dart';

class AdminAddProductPage extends StatefulWidget {
  const AdminAddProductPage({super.key});

  @override
  State<AdminAddProductPage> createState() => _AdminAddProductPageState();
}

class _AdminAddProductPageState extends State<AdminAddProductPage> {
  final _formKey = GlobalKey<FormState>();

  String name = "";
  String image = "";
  String price = "";
  String unit = "";
  String description = "";
  String? selectedCategory;
  bool isNew = false;
  double? discount;

  File? selectedImageFile;
  final ImagePicker _picker = ImagePicker();

  final List<String> categories = [
    'Buah',
    'Sayur',
    'Minuman',
    'Kebutuhan Pokok',
    'Minyak Goreng',
    'Peralatan Rumah Tangga',
    'Perlengkapan Bayi',
  ];

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        selectedImageFile = File(pickedFile.path);
        image = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Produk"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _inputField(
                label: "Nama Produk",
                validator: _requiredValidator,
                onSaved: (val) => name = val!,
              ),
              _inputField(
                label: "Harga",
                validator: _requiredValidator,
                keyboard: TextInputType.number,
                onSaved: (val) => price = val!,
              ),
              _inputField(
                label: "unit",
                validator: _requiredValidator,
                onSaved: (val) => unit = val!,
              ),
              _inputField(
                label: "URL Gambar",
                onSaved: (val) {
                  if (selectedImageFile == null && val!.isNotEmpty) image = val;
                },
              ),

              const SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _pickImage,
                    child: const Text("Pilih Gambar"),
                  ),
                  const SizedBox(width: 12),
                  if (selectedImageFile != null)
                    const Icon(Icons.check_circle, color: Colors.green),
                ],
              ),

              if (selectedImageFile != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    selectedImageFile!,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],

              const SizedBox(height: 12),
              _inputField(
                label: "Deskripsi",
                maxLines: 3,
                onSaved: (val) => description = val!,
              ),

              DropdownButtonFormField<String>(
                decoration: _inputDecoration("Kategori"),
                items: categories
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => selectedCategory = val),
              ),

              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text("Produk Baru"),
                value: isNew,
                activeThumbColor: AppColors.primaryDark,
                onChanged: (val) => setState(() => isNew = val),
              ),

              _inputField(
                label: "Diskon (%)",
                keyboard: TextInputType.number,
                onSaved: (val) => discount = double.tryParse(val ?? ""),
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _saveProduct,
                  child: const Text(
                    "Simpan Produk",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  String? _requiredValidator(String? val) => val!.isEmpty ? "Tidak boleh kosong" : null;

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColors.backgroundLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _inputField({
    required String label,
    String? Function(String?)? validator,
    void Function(String?)? onSaved,
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        decoration: _inputDecoration(label),
        validator: validator,
        onSaved: onSaved,
        keyboardType: keyboard,
        maxLines: maxLines,
      ),
    );
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (image.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pilih atau masukkan gambar dulu")),
        );
        return;
      }

      if (selectedCategory == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pilih kategori dulu")),
        );
        return;
      }

      final newProduct = ProductModel(
        id: DateTime.now().toString(),
        name: name,
        image: image,
        price: price,
        unit: unit,
        description: description.isNotEmpty ? description : 'Produk baru dari admin',
        isNew: isNew,
        discount: discount,
        category: selectedCategory,
      );

      ProductData.allProducts.add(newProduct);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Produk berhasil ditambahkan")),
      );

      Navigator.pop(context);
    }
  }
}