import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_image.dart';

/// Widget hiển thị một sản phẩm dạng card trong GridView.
///
/// Layout: Stack bao ngoài để đặt badge discount ở góc trên phải.
///
/// Card
/// └── InkWell
///     └── Stack
///         ├── Row
///         │   ├── Image (trái, 105×105)
///         │   └── Expanded → Column (tên, mô tả, giá)
///         └── Positioned (top:8, right:8) → Discount Badge
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            // ── Nội dung chính: ảnh trái + thông tin phải ─────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Ảnh sản phẩm bên trái (kích thước cố định 105×105)
                _buildImage(),

                // Thông tin bên phải (Expanded chiếm phần còn lại)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                    child: _buildInfo(),
                  ),
                ),
              ],
            ),

            // ── Badge giảm giá ở góc trên bên phải ────────────────
            if (product.discountPercent > 0)
              Positioned(
                top: 8,
                right: 8,
                child: _buildDiscountBadge(),
              ),
          ],
        ),
      ),
    );
  }

  // ─── Ảnh với Hero animation ──────────────────────────────────────────────

  Widget _buildImage() {
    return Hero(
      tag: 'product-image-${product.id}',
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
        // ProductImage tự động chọn Image.asset hoặc Image.network
        child: ProductImage(
          imageSource: product.image,
          width: 105,
          height: 105,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ─── Thông tin sản phẩm (không còn dòng discount gạch ngang) ─────────────

  Widget _buildInfo() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tên sản phẩm — tối đa 1 dòng
        Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),

        // Mô tả ngắn — tối đa 2 dòng
        Text(
          product.description,
          style: TextStyle(fontSize: 11, color: Colors.grey[600], height: 1.3),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),

        // Giá sau giảm (màu đỏ)
        Text(
          _formatPrice(product.discountedPrice),
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  // ─── Badge phần trăm giảm giá ────────────────────────────────────────────

  /// Badge nhỏ ở góc trên phải card.
  /// Hiển thị dạng "-10%" với nền đỏ, chữ trắng, bo góc.
  Widget _buildDiscountBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '-${product.discountPercent.toStringAsFixed(0)}%',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          height: 1,
        ),
      ),
    );
  }

  // ─── Helper format giá ────────────────────────────────────────────────────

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
