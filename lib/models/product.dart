class Product {
  final String id;
  final String name;
  final String tagline;
  final double price;
  final String currency;
  final String image;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.currency,
    required this.image,
    required this.description,
    required this.specs,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final priceRaw = json['price'];
    final double priceValue = priceRaw is num
        ? priceRaw.toDouble()
        : double.tryParse(
                priceRaw.toString().replaceAll(RegExp(r'[^0-9.]'), '')) ??
            0;
    final rawSpecs = (json['specs'] as Map<String, dynamic>? ?? {});
    return Product(
      id: json['id'].toString(),
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      price: priceValue,
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ?? '',
      specs: rawSpecs.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  String get priceLabel => '\$${price.toStringAsFixed(0)}';

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'price': price,
        'currency': currency,
        'image': image,
        'description': description,
        'specs': specs,
      };
}
