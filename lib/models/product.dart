class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final String brand;
  final String category;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.brand,
    required this.category,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Sem título',
      description: json['description'] ?? 'Sem descrição',
      price: (json['price'] ?? 0).toDouble(),
      thumbnail: json['thumbnail'] ?? '',
      brand: json['brand'] ?? 'Marca desconhecida',
      category: json['category'] ?? 'Sem categoria',
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }
}