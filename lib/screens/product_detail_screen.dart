import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_image.dart';

/// Màn hình chi tiết sản phẩm (tab Product Detail).
///
/// Responsive layout (LayoutBuilder):
/// - width > 600: Row — ảnh trái (flex:4) | thông tin phải (flex:6, scrollable)
/// - width <= 600: Column — ảnh trên (chiều cao giới hạn) | thông tin dưới (scrollable)
///
/// Không dùng Navigator.push/pop — điều hướng qua BottomNavigationBar.
class ProductDetailScreen extends StatelessWidget {
  /// Sản phẩm đang xem. Null → empty state.
  final Product? product;

  const ProductDetailScreen({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    if (product == null) return _buildEmptyState(context);
    return _buildDetail(context, product!);
  }

  // ─── Empty State ──────────────────────────────────────────────────────────

  Widget _buildEmptyState(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: const SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.touch_app_outlined, size: 80, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'No product selected',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 8),
              Text(
                'Vui lòng chọn sản phẩm từ tab Home',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Detail ───────────────────────────────────────────────────────────────

  Widget _buildDetail(BuildContext context, Product p) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Không có back button — dùng BottomNav
      ),
      // SafeArea đảm bảo nội dung không bị che bởi system UI
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWide = constraints.maxWidth > 600;
            return isWide
                ? _buildWideLayout(p)    // Tablet: Row
                : _buildNarrowLayout(p); // Phone: Column
          },
        ),
      ),
    );
  }

  // ─── Layout phone: Column (scrollable) ───────────────────────────────────

  Widget _buildNarrowLayout(Product p) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh giới hạn chiều cao tối đa để không chiếm hết màn hình
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 260),
            child: _buildHeroImage(p),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: _buildProductInfo(p),
          ),
        ],
      ),
    );
  }

  // ─── Layout tablet: Row ───────────────────────────────────────────────────

  Widget _buildWideLayout(Product p) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Ảnh bên trái (flex: 4, ~40%)
        Expanded(
          flex: 4,
          child: _buildHeroImage(p),
        ),
        // Thông tin bên phải (flex: 6, ~60%, scrollable)
        Expanded(
          flex: 6,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: _buildProductInfo(p),
          ),
        ),
      ],
    );
  }

  // ─── Hero Image ───────────────────────────────────────────────────────────

  Widget _buildHeroImage(Product p) {
    return Hero(
      tag: 'product-image-${p.id}',
      // ProductImage tự động chọn Image.asset hoặc Image.network
      child: ProductImage(
        imageSource: p.image,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  // ─── Thông tin sản phẩm ───────────────────────────────────────────────────

  Widget _buildProductInfo(Product p) {
    final hasDiscount = p.discountPercent > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tên sản phẩm
        Text(
          p.name,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),

        // Giá sau giảm
        Text(
          _formatPrice(p.discountedPrice),
          style: const TextStyle(
            color: Colors.red,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),

        // Giá gốc + badge giảm giá
        if (hasDiscount)
          Wrap(
            spacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                _formatPrice(p.price),
                style: TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey[500],
                  fontSize: 15,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_offer, size: 13, color: Colors.red),
                    const SizedBox(width: 4),
                    Text(
                      'Giảm ${p.discountPercent.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 12),

        // Mô tả đầy đủ
        const Text(
          'Mô tả sản phẩm',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          p.description,
          style: TextStyle(fontSize: 14, color: Colors.grey[700], height: 1.6),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // ─── Helper ───────────────────────────────────────────────────────────────

  String _formatPrice(double price) {
    final formatted = price
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
        );
    return '$formatted ₫';
  }
}
