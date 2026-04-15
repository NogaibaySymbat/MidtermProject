import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_state.dart';
import '../models/coffee_model.dart';
import '../theme.dart';

class DetailScreen extends StatefulWidget {
  final CoffeeItem coffee;
  const DetailScreen({super.key, required this.coffee});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late String _selectedMilk;
  late String _selectedSize;

  @override
  void initState() {
    super.initState();
    _selectedMilk = widget.coffee.milkOptions.first;
    _selectedSize = widget.coffee.sizes.first;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final coffee = widget.coffee;

    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: Column(
        children: [
          // Hero image
          Stack(
            children: [
              SizedBox(
                height: 320,
                width: double.infinity,
                child: Image.asset(
                  coffee.imageAsset,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.brownMedium,
                    child: const Icon(Icons.coffee, color: Colors.white38, size: 80),
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x55000000), Colors.transparent],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _CircleBtn(
                          icon: Icons.arrow_back_ios_new,
                          onTap: () => Navigator.pop(context),
                        ),
                        _CircleBtn(
                          icon: coffee.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: coffee.isFavorite ? Colors.red : AppColors.brownDark,
                          onTap: () => state.toggleFavorite(coffee.id),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Info panel
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                coffee.name,
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.brownDark,
                                ),
                              ),
                              Text(
                                'With $_selectedMilk milk',
                                style: GoogleFonts.lato(color: AppColors.grey, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.brown,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star, color: AppColors.star, size: 14),
                              const SizedBox(width: 4),
                              Text(
                                coffee.rating.toString(),
                                style: GoogleFonts.lato(color: Colors.white, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    Text(
                      coffee.description,
                      style: GoogleFonts.lato(color: AppColors.grey, height: 1.6, fontSize: 14),
                    ),

                    const SizedBox(height: 24),
                    Text(
                      'Choose Milk',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.brownDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: coffee.milkOptions.map((milk) {
                        final selected = _selectedMilk == milk;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedMilk = milk),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                            decoration: BoxDecoration(
                              color: selected ? AppColors.brown : AppColors.greyLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              milk,
                              style: GoogleFonts.lato(
                                color: selected ? Colors.white : AppColors.brownDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),
                    Text(
                      'Coffee Size',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.brownDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: coffee.sizes.map((size) {
                        final selected = _selectedSize == size;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedSize = size),
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: selected ? AppColors.brown : AppColors.greyLight,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                size,
                                style: GoogleFonts.lato(
                                  color: selected ? Colors.white : AppColors.brownDark,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Price',
                                style: GoogleFonts.lato(color: AppColors.grey, fontSize: 12)),
                            Text(
                              '\$${coffee.price.toStringAsFixed(2)}',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.brownDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<AppState>().addToCart(coffee, _selectedMilk, _selectedSize);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${coffee.name} added to cart!',
                                      style: GoogleFonts.lato()),
                                  backgroundColor: AppColors.brownMedium,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.brown,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: Text('Order Now',
                                style: GoogleFonts.playfairDisplay(
                                    fontSize: 17, fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  const _CircleBtn({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
        ),
        child: Icon(icon, size: 18, color: color ?? AppColors.brownDark),
      ),
    );
  }
}