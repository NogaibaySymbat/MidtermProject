import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_state.dart';
import '../models/coffee_model.dart';
import '../theme.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final categories = ['Hot Coffee', 'Cold Coffee', 'Others'];

    final List<CoffeeItem> displayList = _searchQuery.isNotEmpty
        ? state.search(_searchQuery)
        : state.filteredCoffees;

    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: CustomScrollView(
        slivers: [
          // ── HERO BANNER ──
          SliverToBoxAdapter(
            child: Stack(
              children: [
                // Full-width image, no horizontal padding
                SizedBox(
                  height: 280,
                  width: double.infinity,
                  child: Image.network(
                    state.selectedCategory == 'Hot Coffee'
                        ? 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=800'
                        : state.selectedCategory == 'Cold Coffee'
                        ? 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=800'
                        : 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=800',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.brownMedium),
                  ),
                ),
                // Multi-layer gradient: subtle top, strong bottom
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.35, 0.75, 1.0],
                        colors: [
                          Color(0x66000000),
                          Color(0x22000000),
                          Color(0x99100400),
                          Color(0xEE1A0800),
                        ],
                      ),
                    ),
                  ),
                ),
                // Bell — top right
                Positioned(
                  top: 52,
                  right: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const _NotificationsPage()),
                    ),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                      ),
                      child: const Icon(Icons.notifications_none, color: Colors.white, size: 22),
                    ),
                  ),
                ),
                // Category badge — top left
                Positioned(
                  top: 52,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                    ),
                    child: Text(
                      state.selectedCategory == 'Hot Coffee' ? 'Hot Coffee'
                          : state.selectedCategory == 'Cold Coffee' ? 'Cold Coffee'
                          : 'Others',
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                // Text — bottom
                Positioned(
                  left: 22,
                  right: 22,
                  bottom: 28,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hey there',
                        style: GoogleFonts.lato(
                          fontSize: 15,
                          color: Colors.white.withOpacity(0.75),
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'What would you like?',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── SEARCH ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.brown,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 18),
                    const Icon(Icons.search, color: Colors.white60, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _searchQuery = v),
                        style: GoogleFonts.lato(color: Colors.white, fontSize: 15),
                        decoration: InputDecoration(
                          hintText: 'Search For Coffee',
                          hintStyle: GoogleFonts.lato(color: Colors.white54, fontSize: 15),
                          border: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    if (_searchQuery.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(right: 14),
                          child: Icon(Icons.close, color: Colors.white60, size: 18),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // ── CATEGORY TABS ──
          if (_searchQuery.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  children: categories.map((cat) {
                    final selected = state.selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => state.setCategory(cat),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 28),
                        child: Column(
                          children: [
                            Text(
                              cat,
                              style: GoogleFonts.lato(
                                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                                color: selected ? AppColors.brownDark : AppColors.grey,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 5),
                            if (selected)
                              Container(
                                height: 2,
                                width: 28,
                                decoration: BoxDecoration(
                                  color: AppColors.brownDark,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

          // ── GRID ──
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (ctx, i) => _CoffeeCard(item: displayList[i]),
                childCount: displayList.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}

class _CoffeeCard extends StatelessWidget {
  final CoffeeItem item;
  const _CoffeeCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final state = context.read<AppState>();
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailScreen(coffee: item)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.brownMedium.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      item.imageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.brownLight,
                        child: const Icon(Icons.coffee, color: Colors.white54, size: 40),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => state.toggleFavorite(item.id),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            item.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: item.isFavorite ? Colors.red : AppColors.grey,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: GoogleFonts.playfairDisplay(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppColors.brownDark,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.milkOptions.first == 'No Milk'
                        ? 'Pure Espresso'
                        : 'With ${item.milkOptions.first} Milk',
                    style: GoogleFonts.lato(fontSize: 11, color: AppColors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: AppColors.star, size: 13),
                          const SizedBox(width: 3),
                          Text(
                            item.rating.toString(),
                            style: GoogleFonts.lato(
                              fontSize: 11,
                              color: AppColors.brownDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brownDark,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── NOTIFICATIONS PAGE ──────────────────────────────────────────────────────
class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage({super.key});

  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  bool _orders = true;
  bool _promos = true;
  bool _news = false;
  bool _sound = true;

  final List<Map<String, dynamic>> _recent = [
    {
      'icon': Icons.coffee,
      'title': 'Your order is ready! ',
      'body': 'Cappuccino is waiting for you',
      'time': '2 min ago',
      'read': false,
    },
    {
      'icon': Icons.local_offer_outlined,
      'title': 'Special offer ',
      'body': 'Get 20% off on Cold Brew today',
      'time': '1 hour ago',
      'read': false,
    },
    {
      'icon': Icons.star_outline,
      'title': 'You earned points!',
      'body': '+20 points added to your account',
      'time': '3 hours ago',
      'read': true,
    },
    {
      'icon': Icons.local_shipping_outlined,
      'title': 'Order delivered',
      'body': 'Your Latte has been delivered',
      'time': 'Yesterday',
      'read': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E1C0A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (final n in _recent) n['read'] = true;
            }),
            child: Text(
              'Mark all read',
              style: GoogleFonts.lato(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Recent notifications
          Text(
            'Recent',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2A1106),
            ),
          ),
          const SizedBox(height: 12),
          ..._recent.asMap().entries.map((e) {
            final i = e.key;
            final n = e.value;
            final bool read = n['read'] as bool;
            return GestureDetector(
              onTap: () => setState(() => _recent[i]['read'] = true),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: read ? Colors.white : const Color(0xFFF5EFE6),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: read ? Colors.transparent : const Color(0xFF8B5E3C).withOpacity(0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6B3A2A).withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: read
                            ? const Color(0xFFE8E8E8)
                            : const Color(0xFF3E1C0A),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        n['icon'] as IconData,
                        color: read ? const Color(0xFF8B8B8B) : Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  n['title'] as String,
                                  style: GoogleFonts.lato(
                                    fontWeight: read ? FontWeight.w500 : FontWeight.w700,
                                    fontSize: 14,
                                    color: const Color(0xFF2A1106),
                                  ),
                                ),
                              ),
                              if (!read)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF8B5E3C),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            n['body'] as String,
                            style: GoogleFonts.lato(
                              color: const Color(0xFF8B8B8B),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            n['time'] as String,
                            style: GoogleFonts.lato(
                              color: const Color(0xFF8B5E3C),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 24),

          // Settings section
          Text(
            'Settings',
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2A1106),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6B3A2A).withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _Toggle(label: 'Order Updates', subtitle: 'Track your orders in real time',
                    value: _orders, onChanged: (v) => setState(() => _orders = v)),
                const Divider(height: 1, indent: 20, endIndent: 20, color: Color(0xFFE8E8E8)),
                _Toggle(label: 'Promotions & Deals', subtitle: 'Exclusive discounts and offers',
                    value: _promos, onChanged: (v) => setState(() => _promos = v)),
                const Divider(height: 1, indent: 20, endIndent: 20, color: Color(0xFFE8E8E8)),
                _Toggle(label: 'News & Updates', subtitle: 'New items and app features',
                    value: _news, onChanged: (v) => setState(() => _news = v)),
                const Divider(height: 1, indent: 20, endIndent: 20, color: Color(0xFFE8E8E8)),
                _Toggle(label: 'Sound', subtitle: 'Play sound for alerts',
                    value: _sound, onChanged: (v) => setState(() => _sound = v)),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _Toggle({required this.label, required this.subtitle,
    required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.lato(
                    fontWeight: FontWeight.w600, fontSize: 14,
                    color: const Color(0xFF2A1106))),
                Text(subtitle, style: GoogleFonts.lato(
                    color: const Color(0xFF8B8B8B), fontSize: 12)),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged,
              activeColor: const Color(0xFF3E1C0A)),
        ],
      ),
    );
  }
}