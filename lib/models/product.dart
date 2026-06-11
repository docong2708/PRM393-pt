/// Model đại diện cho một sản phẩm trong ứng dụng
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double discountPercent;
  final String image;

  /// Constructor đầy đủ tham số
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPercent,
    required this.image,
  });

  /// Tính giá sau khi giảm
  double get discountedPrice => price * (1 - discountPercent / 100);

  /// Tạo Product từ JSON (hữu ích khi gọi API)
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      discountPercent: (json['discountPercent'] as num).toDouble(),
      image: json['image'] as String,
    );
  }

  /// Chuyển Product thành JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPercent': discountPercent,
      'image': image,
    };
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, discount: $discountPercent%)';
  }
}
