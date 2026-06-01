class Restaurant {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double rating;
  final int deliveryTime;
  final double deliveryFee;
  final String cuisine;
  final bool isOpen;
  final bool isFeatured;

  const Restaurant({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.cuisine,
    this.isOpen = true,
    this.isFeatured = false,
  });
}

class Category {
  final String id;
  final String name;
  final String icon;
  final String imageUrl;
  final String description;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageUrl,
    required this.description,
  });
}

// ─── Sample Data ───────────────────────────────────────────────────────────────

class AppData {
  static const List<Category> categories = [
    Category(
      id: 'food',
      name: 'Order Food',
      icon: '🍔',
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600',
      description: 'Find deals, free delivery, and more from our restaurant partners.',
    ),
    Category(
      id: 'groceries',
      name: 'Order Groceries',
      icon: '🛒',
      imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=600',
      description: "Don't stand in line. Order from top stores delivering groceries to you.",
    ),
    Category(
      id: 'flowers',
      name: 'Order Flowers',
      icon: '🌸',
      imageUrl: 'https://images.unsplash.com/photo-1487530811015-780f496a6b5c?w=600',
      description: 'Whatever the occasion, say it with flowers. We deliver to your loved ones.',
    ),
    Category(
      id: 'medicine',
      name: 'Order Medicine',
      icon: '💊',
      imageUrl: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=600',
      description: 'Get your medications delivered fast and safely to your door.',
    ),
    Category(
      id: 'mart',
      name: 'Order Mart',
      icon: '🏪',
      imageUrl: 'https://images.unsplash.com/photo-1534723452862-4c874018d66d?w=600',
      description: 'Quick delivery from your nearest mart. Snacks, drinks & more.',
    ),
  ];

  static const List<Restaurant> foodRestaurants = [
    Restaurant(id: 'f1', name: 'abo salah el kababgy', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400', rating: 4.8, deliveryTime: 25, deliveryFee: 0, cuisine: 'Egyptian', isFeatured: true),
    Restaurant(id: 'f2', name: '3ageba', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?w=400', rating: 4.6, deliveryTime: 35, deliveryFee: 10, cuisine: 'Egyptian'),
    Restaurant(id: 'f3', name: 'spicy', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400', rating: 4.5, deliveryTime: 30, deliveryFee: 5, cuisine: 'Spicy'),
    Restaurant(id: 'f4', name: 'hotmix', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400', rating: 4.7, deliveryTime: 20, deliveryFee: 0, cuisine: 'Mixed', isFeatured: true),
    Restaurant(id: 'f5', name: 'ebn elsham', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400', rating: 4.9, deliveryTime: 40, deliveryFee: 15, cuisine: 'Syrian'),
    Restaurant(id: 'f6', name: 'zen elsham', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1561651823-34feb02250e4?w=400', rating: 4.4, deliveryTime: 15, deliveryFee: 0, cuisine: 'Syrian'),
    Restaurant(id: 'f7', name: 'food in fire', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400', rating: 4.3, deliveryTime: 30, deliveryFee: 8, cuisine: 'Grilled'),
    Restaurant(id: 'f8', name: 'koshary hend', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400', rating: 4.6, deliveryTime: 45, deliveryFee: 0, cuisine: 'Egyptian'),
    Restaurant(id: 'f9', name: 'kababgy el dahan', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400', rating: 4.7, deliveryTime: 20, deliveryFee: 0, cuisine: 'Kebab'),
    Restaurant(id: 'f10', name: 'koshray akher ensgam', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?w=400', rating: 4.5, deliveryTime: 25, deliveryFee: 5, cuisine: 'Koshary'),
    Restaurant(id: 'f11', name: 'koshray el wensh', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400', rating: 4.8, deliveryTime: 22, deliveryFee: 0, cuisine: 'Koshary'),
    Restaurant(id: 'f12', name: 'masmat elsyeda zeinab', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400', rating: 4.6, deliveryTime: 30, deliveryFee: 5, cuisine: 'Egyptian'),
    Restaurant(id: 'f13', name: 'mahweat el haty', category: 'food', imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400', rating: 4.9, deliveryTime: 35, deliveryFee: 10, cuisine: 'Desserts'),
  ];

  static const List<Restaurant> groceryStores = [
    Restaurant(id: 'g1', name: 'Carrefour Express', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=400', rating: 4.5, deliveryTime: 30, deliveryFee: 0, cuisine: 'Supermarket'),
    Restaurant(id: 'g2', name: 'Seoudi Market', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=400', rating: 4.7, deliveryTime: 25, deliveryFee: 5, cuisine: 'Grocery'),
    Restaurant(id: 'g3', name: 'Spinneys Cairo', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1601598851547-4302969d0614?w=400', rating: 4.6, deliveryTime: 35, deliveryFee: 0, cuisine: 'Supermarket'),
    Restaurant(id: 'g4', name: 'Gourmet Egypt', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1518843875459-f738682238a6?w=400', rating: 4.8, deliveryTime: 40, deliveryFee: 10, cuisine: 'Specialty'),
    Restaurant(id: 'g5', name: 'Metro Market', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=400', rating: 4.4, deliveryTime: 20, deliveryFee: 0, cuisine: 'Grocery'),
    Restaurant(id: 'g6', name: 'Fresh Corner', category: 'groceries', imageUrl: 'https://images.unsplash.com/photo-1464226184884-fa280b87c399?w=400', rating: 4.3, deliveryTime: 15, deliveryFee: 0, cuisine: 'Fresh Produce'),
  ];

  static const List<Restaurant> flowerShops = [
    Restaurant(id: 'fl1', name: 'hany show', category: 'flowers', imageUrl: 'https://images.unsplash.com/photo-1487530811015-780f496a6b5c?w=400', rating: 4.9, deliveryTime: 60, deliveryFee: 15, cuisine: 'Flowers', isFeatured: true),
    Restaurant(id: 'fl2', name: 'gardenia', category: 'flowers', imageUrl: 'https://images.unsplash.com/photo-1490750967868-88df5691cc97?w=400', rating: 4.7, deliveryTime: 45, deliveryFee: 10, cuisine: 'Arrangements'),
  ];

  static const List<Restaurant> pharmacies = [
    Restaurant(id: 'm1', name: 'dr mohamed', category: 'medicine', imageUrl: 'https://images.unsplash.com/photo-1631549916768-4119b2e5f926?w=400', rating: 4.6, deliveryTime: 30, deliveryFee: 0, cuisine: 'Pharmacy'),
    Restaurant(id: 'm2', name: 'dr ahmed', category: 'medicine', imageUrl: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400', rating: 4.8, deliveryTime: 25, deliveryFee: 0, cuisine: 'Pharmacy', isFeatured: true),
    Restaurant(id: 'm3', name: 'islam el gdeda', category: 'medicine', imageUrl: 'https://images.unsplash.com/photo-1550572017-edd951b55104?w=400', rating: 4.5, deliveryTime: 35, deliveryFee: 5, cuisine: 'Pharmacy'),
    Restaurant(id: 'm4', name: 'arfa el metenawy', category: 'medicine', imageUrl: 'https://images.unsplash.com/photo-1576602976047-174e57a47881?w=400', rating: 4.4, deliveryTime: 40, deliveryFee: 0, cuisine: 'Pharmacy'),
  ];

  static const List<Restaurant> martStores = [
    Restaurant(id: 'ma1', name: 'el barka', category: 'mart', imageUrl: 'https://images.unsplash.com/photo-1534723452862-4c874018d66d?w=400', rating: 4.7, deliveryTime: 20, deliveryFee: 0, cuisine: 'Mart', isFeatured: true),
    Restaurant(id: 'ma2', name: 'el kobaby', category: 'mart', imageUrl: 'https://images.unsplash.com/photo-1605459202052-bcb7d1c89be1?w=400', rating: 4.6, deliveryTime: 15, deliveryFee: 0, cuisine: 'Mart'),
    Restaurant(id: 'ma3', name: 'bashyar', category: 'mart', imageUrl: 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=400', rating: 4.8, deliveryTime: 18, deliveryFee: 0, cuisine: 'Mart'),
    Restaurant(id: 'ma4', name: 'g3ody market', category: 'mart', imageUrl: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=400', rating: 4.5, deliveryTime: 25, deliveryFee: 0, cuisine: 'Mart'),
  ];

  static List<Restaurant> getByCategory(String categoryId) {
    switch (categoryId) {
      case 'food': return foodRestaurants;
      case 'groceries': return groceryStores;
      case 'flowers': return flowerShops;
      case 'medicine': return pharmacies;
      case 'mart': return martStores;
      default: return [];
    }
  }
}
