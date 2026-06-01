import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/app_data.dart';

class RestaurantScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantScreen({super.key, required this.restaurant});

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  final Map<String, int> _cart = {};
  String _selectedTab = 'Menu';
  final List<String> _tabs = ['Menu', 'Reviews', 'Info'];

  // Sample menu items
  final List<Map<String, dynamic>> _menuItems = [
    {
      'id': '1',
      'name': 'Classic Burger',
      'description': 'Beef patty, lettuce, tomato, special sauce',
      'price': 89,
      'emoji': '🍔',
      'popular': true,
    },
    {
      'id': '2',
      'name': 'Crispy Chicken',
      'description': 'Fried chicken fillet, pickles, mayo',
      'price': 75,
      'emoji': '🍗',
      'popular': true,
    },
    {
      'id': '3',
      'name': 'Cheese Fries',
      'description': 'Crispy fries with melted cheddar',
      'price': 45,
      'emoji': '🍟',
      'popular': false,
    },
    {
      'id': '4',
      'name': 'Veggie Wrap',
      'description': 'Grilled veggies, hummus, feta cheese',
      'price': 65,
      'emoji': '🌯',
      'popular': false,
    },
    {
      'id': '5',
      'name': 'Chocolate Shake',
      'description': 'Rich chocolate milkshake, whipped cream',
      'price': 55,
      'emoji': '🥤',
      'popular': true,
    },
    {
      'id': '6',
      'name': 'Caesar Salad',
      'description': 'Romaine, parmesan, croutons, dressing',
      'price': 70,
      'emoji': '🥗',
      'popular': false,
    },
  ];

  int get _totalItems => _cart.values.fold(0, (a, b) => a + b);
  int get _totalPrice =>
      _cart.entries.fold(0, (sum, entry) {
        final item = _menuItems.firstWhere((m) => m['id'] == entry.key);
        return sum + (item['price'] as int) * entry.value;
      });

  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;

    return Scaffold(
      backgroundColor: AppTheme.scaffold,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Hero image app bar
              SliverAppBar(
                expandedHeight: 240,
                pinned: true,
                backgroundColor: Colors.white,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppTheme.textDark),
                  ),
                ),
                actions: [
                  Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.favorite_border, size: 18, color: AppTheme.textDark),
                      onPressed: () {},
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.share_outlined, size: 18, color: AppTheme.textDark),
                      onPressed: () {},
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    r.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: Colors.grey[300]),
                  ),
                ),
              ),

              // Restaurant info card
              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              r.name,
                              style: GoogleFonts.poppins(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.success.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: AppTheme.success,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'Open Now',
                                  style: GoogleFonts.poppins(
                                    color: AppTheme.success,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        r.cuisine,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppTheme.textLight,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Stats row
                      Row(
                        children: [
                          _InfoChip(
                            icon: Icons.star_rounded,
                            iconColor: AppTheme.star,
                            label: '${r.rating} (200+)',
                          ),
                          const SizedBox(width: 12),
                          _InfoChip(
                            icon: Icons.access_time_rounded,
                            iconColor: AppTheme.primary,
                            label: '${r.deliveryTime} min',
                          ),
                          const SizedBox(width: 12),
                          _InfoChip(
                            icon: Icons.delivery_dining,
                            iconColor: r.deliveryFee == 0 ? AppTheme.success : AppTheme.textMedium,
                            label: r.deliveryFee == 0 ? 'Free' : '${r.deliveryFee.toInt()} EGP',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Tabs
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyTabsDelegate(
                  tabs: _tabs,
                  selected: _selectedTab,
                  onTap: (tab) => setState(() => _selectedTab = tab),
                ),
              ),

              // Menu items
              if (_selectedTab == 'Menu') ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Row(
                      children: [
                        const Text('🔥', style: TextStyle(fontSize: 16)),
                        const SizedBox(width: 6),
                        Text(
                          'Most Popular',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) {
                        final item = _menuItems[i];
                        final count = _cart[item['id']] ?? 0;
                        return _MenuItemCard(
                          item: item,
                          count: count,
                          onAdd: () => setState(() {
                            _cart[item['id']] = count + 1;
                          }),
                          onRemove: () {
                            if (count > 0) {
                              setState(() {
                                if (count == 1) {
                                  _cart.remove(item['id']);
                                } else {
                                  _cart[item['id']] = count - 1;
                                }
                              });
                            }
                          },
                        );
                      },
                      childCount: _menuItems.length,
                    ),
                  ),
                ),
              ],

              if (_selectedTab == 'Reviews')
                SliverToBoxAdapter(
                  child: _ReviewsPlaceholder(rating: widget.restaurant.rating),
                ),

              if (_selectedTab == 'Info')
                SliverToBoxAdapter(
                  child: _InfoPlaceholder(restaurant: widget.restaurant),
                ),

              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),

          // Cart bar
          if (_totalItems > 0)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _CartBar(totalItems: _totalItems, totalPrice: _totalPrice),
            ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.iconColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppTheme.scaffold,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: iconColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _MenuItemCard({
    required this.item,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: count > 0
            ? Border.all(color: AppTheme.primary.withOpacity(0.3), width: 1.5)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Emoji placeholder
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: AppTheme.scaffold,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                item['emoji'] as String,
                style: const TextStyle(fontSize: 36),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item['name'] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark,
                        ),
                      ),
                    ),
                    if (item['popular'] == true)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          '🔥 Popular',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item['description'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppTheme.textLight,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${item['price']} EGP',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                    // Add/remove controls
                    count == 0
                        ? GestureDetector(
                            onTap: onAdd,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.add, color: Colors.white, size: 18),
                            ),
                          )
                        : Row(
                            children: [
                              GestureDetector(
                                onTap: onRemove,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: AppTheme.scaffold,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppTheme.divider),
                                  ),
                                  child: const Icon(Icons.remove, size: 14, color: AppTheme.textDark),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  '$count',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: AppTheme.textDark,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: onAdd,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.add, size: 14, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartBar extends StatelessWidget {
  final int totalItems;
  final int totalPrice;

  const _CartBar({required this.totalItems, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Cart: $totalItems items • $totalPrice EGP',
                style: GoogleFonts.poppins(),
              ),
              backgroundColor: AppTheme.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$totalItems',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
            Text(
              'View Cart',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
            Text(
              '$totalPrice EGP',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StickyTabsDelegate extends SliverPersistentHeaderDelegate {
  final List<String> tabs;
  final String selected;
  final Function(String) onTap;

  _StickyTabsDelegate({
    required this.tabs,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: Row(
        children: tabs.map((tab) {
          final isSelected = selected == tab;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? AppTheme.primary : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    tab,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                      color: isSelected ? AppTheme.primary : AppTheme.textLight,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  double get maxExtent => 48;
  @override
  double get minExtent => 48;
  @override
  bool shouldRebuild(_StickyTabsDelegate old) =>
      old.selected != selected || old.tabs != tabs;
}

class _ReviewsPlaceholder extends StatelessWidget {
  final double rating;
  const _ReviewsPlaceholder({required this.rating});

  @override
  Widget build(BuildContext context) {
    final reviews = [
      {'name': 'Ahmed K.', 'rating': 5, 'comment': 'Amazing food! Fast delivery and everything was hot.', 'time': '2 days ago'},
      {'name': 'Sara M.', 'rating': 4, 'comment': 'Really good quality. Will order again for sure!', 'time': '1 week ago'},
      {'name': 'Mohamed A.', 'rating': 5, 'comment': 'Best burger in Cairo. Highly recommended!', 'time': '2 weeks ago'},
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Rating summary
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      rating.toString(),
                      style: GoogleFonts.poppins(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.textDark,
                      ),
                    ),
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(
                          Icons.star_rounded,
                          color: i < rating.round() ? AppTheme.star : Colors.grey[300],
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '200+ reviews',
                      style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textLight),
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    children: [5, 4, 3, 2, 1].map((star) {
                      final width = [0.7, 0.2, 0.06, 0.03, 0.01][5 - star];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Text('$star', style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textLight)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(3),
                                child: LinearProgressIndicator(
                                  value: width,
                                  backgroundColor: Colors.grey[200],
                                  color: AppTheme.star,
                                  minHeight: 6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...reviews.map((r) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: AppTheme.primary.withOpacity(0.15),
                          child: Text(
                            (r['name'] as String)[0],
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                r['name'] as String,
                                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                              ),
                              Text(
                                r['time'] as String,
                                style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textLight),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: List.generate(
                            r['rating'] as int,
                            (_) => const Icon(Icons.star_rounded, color: AppTheme.star, size: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      r['comment'] as String,
                      style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textMedium),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _InfoPlaceholder extends StatelessWidget {
  final Restaurant restaurant;
  const _InfoPlaceholder({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            const _InfoRow(icon: Icons.location_on_outlined, label: 'Address', value: 'Cairo, Egypt'),
            const Divider(color: AppTheme.divider, height: 24),
            const _InfoRow(icon: Icons.access_time_outlined, label: 'Hours', value: '9:00 AM – 12:00 AM'),
            const Divider(color: AppTheme.divider, height: 24),
            const _InfoRow(icon: Icons.phone_outlined, label: 'Phone', value: '+20 2 XXXX XXXX'),
            const Divider(color: AppTheme.divider, height: 24),
            _InfoRow(
              icon: Icons.delivery_dining_outlined,
              label: 'Delivery',
              value: restaurant.deliveryFee == 0 ? 'Free delivery' : '${restaurant.deliveryFee.toInt()} EGP',
            ),
            const Divider(color: AppTheme.divider, height: 24),
            _InfoRow(icon: Icons.access_time_rounded, label: 'Delivery Time', value: '${restaurant.deliveryTime}–${restaurant.deliveryTime + 10} min'),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textLight),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
