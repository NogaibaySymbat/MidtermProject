import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_state.dart';
import '../theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final cart = state.cart;

    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Text('My Cart',
                  style: GoogleFonts.playfairDisplay(
                      fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.brownDark)),
            ),
            if (cart.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.coffee_outlined, size: 80, color: AppColors.greyLight),
                      const SizedBox(height: 16),
                      Text('Your cart is empty',
                          style: GoogleFonts.lato(color: AppColors.grey, fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Add some coffee to get started',
                          style: GoogleFonts.lato(color: AppColors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              )
            else ...[
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: cart.length,
                  itemBuilder: (ctx, i) {
                    final item = cart[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.brownMedium.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                            child: Image.asset(
                              item.coffee.imageAsset,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 90,
                                height: 90,
                                color: AppColors.brownLight,
                                child: const Icon(Icons.coffee, color: Colors.white54),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.coffee.name,
                                    style: GoogleFonts.playfairDisplay(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.brownDark)),
                                const SizedBox(height: 2),
                                Text('${item.selectedMilk} • ${item.selectedSize}',
                                    style:
                                    GoogleFonts.lato(color: AppColors.grey, fontSize: 11)),
                                const SizedBox(height: 8),
                                Text('\$${item.total.toStringAsFixed(2)}',
                                    style: GoogleFonts.playfairDisplay(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.brownDark)),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              _QtyBtn(icon: Icons.add, onTap: () => state.updateQuantity(i, 1)),
                              const SizedBox(height: 4),
                              Text('${item.quantity}',
                                  style: GoogleFonts.playfairDisplay(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      color: AppColors.brownDark)),
                              const SizedBox(height: 4),
                              _QtyBtn(icon: Icons.remove, onTap: () => state.updateQuantity(i, -1)),
                            ],
                          ),
                          const SizedBox(width: 14),
                        ],
                      ),
                    );
                  },
                ),
              ),
              // Summary
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.brown,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    _SummaryRow(label: 'Subtotal', value: '\$${state.cartTotal.toStringAsFixed(2)}'),
                    const SizedBox(height: 8),
                    _SummaryRow(label: 'Delivery Fee', value: '\$1.00'),
                    const Divider(color: Colors.white24, height: 24),
                    _SummaryRow(
                      label: 'Total',
                      value: '\$${(state.cartTotal + 1).toStringAsFixed(2)}',
                      bold: true,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          state.clearCart();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('✓ Order placed! +20 points',
                                  style: GoogleFonts.lato()),
                              backgroundColor: Colors.green.shade700,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.brownDark,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text('Place Order',
                            style: GoogleFonts.playfairDisplay(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: AppColors.brownDark),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _SummaryRow({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: bold
                ? GoogleFonts.playfairDisplay(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)
                : GoogleFonts.lato(color: Colors.white70, fontSize: 14)),
        Text(value,
            style: bold
                ? GoogleFonts.playfairDisplay(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)
                : GoogleFonts.lato(color: Colors.white, fontSize: 14)),
      ],
    );
  }
}