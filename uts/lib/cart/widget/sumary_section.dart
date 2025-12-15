import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts/data/providers/cart_provider.dart';
import 'package:uts/data/providers/order_provider.dart';
import 'package:uts/home/pages/order_succes_page.dart';
import '../../theme/colors.dart';

class SummarySection extends StatelessWidget {
  final double subtotal, shipping, total;

  const SummarySection({
    super.key,
    required this.subtotal,
    required this.shipping,
    required this.total,
  });

  String _formatRupiah(double value) {
    return "Rp ${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => "${m[1]}.")}";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: .15),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _row("Subtotal", _formatRupiah(subtotal)),
          _row("Ongkos Kirim", _formatRupiah(shipping)),
          const Divider(thickness: 1, height: 20),
          _row("Total", _formatRupiah(total), bold: true),
          const SizedBox(height: 16),
          _checkoutButton(context),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
            Text(value,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: bold ? 16 : 14,
                    fontWeight: bold ? FontWeight.bold : FontWeight.w500)),
          ],
        ),
      );

  Widget _checkoutButton(BuildContext context) => SizedBox(
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
          ),
          onPressed: () {
            final cartProvider = Provider.of<CartProvider>(context, listen: false);
            final orderProvider = Provider.of<OrderProvider>(context, listen: false);

            // Simpan pesanan ke OrderProvider
            orderProvider.addOrder(
              orderId: 'ORD',
              user: "User A",
              address: "Default Address",
              paymentMethod: "Credit Card",
              total: total,
              items: cartProvider.cartItems,
            );

            // Kosongkan keranjang
            cartProvider.clearCart();

            // Pindah ke halaman sukses
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
            );
          },
          child: Ink(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Center(
              child: Text(
                "Checkout",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
          ),
        ),
      );
}
