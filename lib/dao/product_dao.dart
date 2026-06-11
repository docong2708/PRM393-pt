import '../models/product.dart';

/// Data Access Object - cung cấp dữ liệu sản phẩm mẫu (Whey & Creatine)
/// và các phương thức truy vấn
class ProductDAO {
  /// Danh sách sản phẩm mẫu — thực phẩm bổ sung thể thao
  static final List<Product> _products = [
    const Product(
      id: '1',
      name: 'Optimum Nutrition Gold Standard Whey',
      description: '100% Whey Protein, 24g protein/serving, hương Chocolate Fudge, 2.27kg',
      price: 1850000,
      discountPercent: 10,
      image: 'asset://lib/assets/optimum.jpg',  // Ảnh local từ lib/assets
    ),
    const Product(
      id: '2',
      name: 'MuscleTech Nitro-Tech Whey',
      description: 'Whey Protein + Creatine, 30g protein/serving, tăng cơ nhanh, 1.8kg',
      price: 1650000,
      discountPercent: 15,
      image: 'asset://lib/assets/muscle.webp',
    ),
    const Product(
      id: '3',
      name: 'Dymatize ISO100 Whey Isolate',
      description: 'Whey Isolate tinh khiết 25g protein, 0g đường, hấp thụ nhanh, 2.3kg',
      price: 2100000,
      discountPercent: 5,
      image: 'asset://lib/assets/iso.webp',
    ),
    const Product(
      id: '4',
      name: 'Creatine Monohydrate ON Micronized',
      description: 'Creatine Monohydrate siêu mịn, 5g/serving, tăng sức mạnh & sức bền, 317g',
      price: 450000,
      discountPercent: 20,
      image: 'asset://lib/assets/mono.webp',
    ),
    const Product(
      id: '5',
      name: 'MuscleTech Platinum Creatine',
      description: 'Micronized Creatine 100% tinh khiết, 8g/serving, HPLC tested, 400g',
      price: 520000,
      discountPercent: 8,
      image: 'asset://lib/assets/ostrovit.webp',
    ),
  ];

  /// Trả về toàn bộ danh sách sản phẩm
  List<Product> getAllProduct() {
    return List.unmodifiable(_products);
  }

  /// Tìm sản phẩm theo tên (không phân biệt hoa thường)
  List<Product> findProductByName(String name) {
    final keyword = name.toLowerCase().trim();
    return _products
        .where((p) => p.name.toLowerCase().contains(keyword))
        .toList();
  }
}
