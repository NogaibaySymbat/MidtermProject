import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_state.dart';
import '../theme.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<AppState>().favoriteCoffees;

    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Text(
                'My Favourites',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.brownDark,
                ),
              ),
            ),
            if (favorites.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border, size: 80, color: AppColors.greyLight),
                      const SizedBox(height: 16),
                      Text('No favourites yet',
                          style: GoogleFonts.lato(color: AppColors.grey, fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Tap ♡ on any coffee to save it',
                          style: GoogleFonts.lato(color: AppColors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: favorites.length,
                  itemBuilder: (ctx, i) {
                    final coffee = favorites[i];
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(coffee: coffee)),
                      ),
                      child: Container(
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
                                coffee.imageAsset,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 100,
                                  height: 100,
                                  color: AppColors.brownLight,
                                  child: const Icon(Icons.coffee, color: Colors.white54),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(coffee.name,
                                      style: GoogleFonts.playfairDisplay(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                          color: AppColors.brownDark)),
                                  const SizedBox(height: 4),
                                  Text(coffee.category,
                                      style:
                                      GoogleFonts.lato(color: AppColors.grey, fontSize: 12)),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: AppColors.star, size: 14),
                                      const SizedBox(width: 4),
                                      Text(coffee.rating.toString(),
                                          style: GoogleFonts.lato(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.brownDark)),
                                      const Spacer(),
                                      Text('\$${coffee.price.toStringAsFixed(2)}',
                                          style: GoogleFonts.playfairDisplay(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 16,
                                              color: AppColors.brownDark)),
                                      const SizedBox(width: 16),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.read<AppState>().toggleFavorite(coffee.id),
                              child: const Padding(
                                padding: EdgeInsets.all(16),
                                child: Icon(Icons.favorite, color: Colors.red, size: 22),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}