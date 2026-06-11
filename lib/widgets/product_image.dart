import 'package:flutter/material.dart';

/// Widget hiển thị ảnh sản phẩm — tự động phân biệt:
/// - `asset://...`  → dùng [Image.asset]
/// - `https://...`  → dùng [Image.network]
///
/// Dùng thay thế trực tiếp cho Image.network hoặc Image.asset trong mọi màn hình.
class ProductImage extends StatelessWidget {
  final String imageSource;
  final double? width;
  final double? height;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.imageSource,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  /// Kiểm tra xem imageSource có phải là asset local không.
  bool get _isAsset => imageSource.startsWith('asset://');

  /// Lấy đường dẫn asset thực tế (bỏ prefix "asset://").
  String get _assetPath => imageSource.replaceFirst('asset://', '');

  @override
  Widget build(BuildContext context) {
    return _isAsset ? _buildAssetImage() : _buildNetworkImage();
  }

  // ─── Ảnh từ asset local ───────────────────────────────────────────────────

  Widget _buildAssetImage() {
    return Image.asset(
      _assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _buildErrorPlaceholder(),
    );
  }

  // ─── Ảnh từ network ───────────────────────────────────────────────────────

  Widget _buildNetworkImage() {
    return Image.network(
      imageSource,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _buildLoadingPlaceholder();
      },
      errorBuilder: (context, error, stackTrace) => _buildErrorPlaceholder(),
    );
  }

  // ─── Placeholder widgets ──────────────────────────────────────────────────

  Widget _buildLoadingPlaceholder() {
    return SizedBox(
      width: width,
      height: height,
      child: Container(
        color: Colors.grey[100],
        child: const Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return SizedBox(
      width: width,
      height: height,
      child: Container(
        color: Colors.grey[200],
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }
}
