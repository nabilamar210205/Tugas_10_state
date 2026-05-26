class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String category;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.imageUrl,
  });

  // Unique earthy boutique products list
  static const List<Product> mockProducts = [
    Product(
      id: 'p1',
      name: 'Speckled Ceramic Mug',
      description: 'Hand-thrown stoneware mug featuring an elegant speckled oat glaze and a comfortable wide handle. Dishwasher and microwave safe. Each piece is unique due to the handcrafted nature of ceramic glazing.',
      price: 24.00,
      rating: 4.8,
      category: 'Ceramics',
      imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=600&auto=format&fit=crop&q=80',
    ),
    Product(
      id: 'p2',
      name: 'Amber Soy Candle',
      description: 'Hand-poured 100% natural soy wax candle scented with organic lavender, cedarwood, and smoke. Comes in a gorgeous amber glass jar with a metal lid, providing 45+ hours of clean, relaxing burn time.',
      price: 18.00,
      rating: 4.9,
      category: 'Home',
      imageUrl: 'https://images.unsplash.com/photo-1603006905003-be475563bc59?w=600&auto=format&fit=crop&q=80',
    ),
    Product(
      id: 'p3',
      name: 'Stonewashed Linen Apron',
      description: 'Crafted from pure organic French flax linen, stonewashed for ultimate softness. Features a classic cross-back design that distributes weight evenly, along with two deep front pockets for tools or towels.',
      price: 45.00,
      rating: 4.7,
      category: 'Home',
      imageUrl: 'https://images.unsplash.com/photo-1594911774802-8822a7079af1?w=600&auto=format&fit=crop&q=80',
    ),
    Product(
      id: 'p4',
      name: 'Monstera Deliciosa Potted',
      description: 'A healthy, thriving Swiss Cheese plant potted in an organic terracotta clay pot with pre-mixed, nutrient-rich organic soil. Ideal for adding a fresh green modern touch to any indoor corner.',
      price: 32.00,
      rating: 4.6,
      category: 'Plants',
      imageUrl: 'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?w=600&auto=format&fit=crop&q=80',
    ),
    Product(
      id: 'p5',
      name: 'Seagrass Storage Basket',
      description: 'Beautifully handwoven natural seagrass basket with robust integrated handles. Versatile and durable—perfect for storing throw blankets, laundry, children\'s toys, or as an elegant decorative planter cover.',
      price: 28.00,
      rating: 4.9,
      category: 'Home',
      imageUrl: 'https://images.unsplash.com/photo-1531835551805-16d864c8d311?w=600&auto=format&fit=crop&q=80',
    ),
    Product(
      id: 'p6',
      name: 'Artisanal Cold-Pressed Olive Oil',
      description: 'Small-batch, extra virgin olive oil harvested from family groves in Greece. Cold-pressed within hours of harvest to retain its intense grassy flavor, peppery finish, and rich health benefits. Net weight 500ml.',
      price: 19.50,
      rating: 4.9,
      category: 'Pantry',
      imageUrl: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=600&auto=format&fit=crop&q=80',
    ),
  ];
}
