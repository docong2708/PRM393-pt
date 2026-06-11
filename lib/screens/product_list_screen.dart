import 'package:flutter/material.dart';
import '../dao/product_dao.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

/// Màn hình danh sách sản phẩm (tab Home).
///
/// Nhận [onProductSelected] từ [MainScreen] để thông báo
/// khi người dùng chọn một sản phẩm — MainScreen sẽ:
///   1. Lưu sản phẩm được chọn.
///   2. Chuyển BottomNavigationBar sang tab Product Detail.
class ProductListScreen extends StatefulWidget {
  /// Callback gọi khi người dùng nhấn vào một sản phẩm.
  final void Function(Product product) onProductSelected;

  const ProductListScreen({super.key, required this.onProductSelected});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductDAO _dao = ProductDAO();
  final TextEditingController _searchController = TextEditingController();

  late List<Product> _displayedProducts;

  @override
  void initState() {
    super.initState();
    _displayedProducts = _dao.getAllProduct();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Xử lý tìm kiếm — không phân biệt hoa thường
  void _onSearchChanged(String query) {
    setState(() {
      _displayedProducts = query.trim().isEmpty
          ? _dao.getAllProduct()
          : _dao.findProductByName(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Column(
        children: [
          // ── Thanh tìm kiếm ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm sản phẩm...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 12,
                ),
              ),
            ),
          ),

          // ── GridView sản phẩm ─────────────────────────────────
          Expanded(
            child: _displayedProducts.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Không tìm thấy sản phẩm',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : _buildResponsiveGrid(),
          ),
        ],
      ),
    );
  }

  /// GridView responsive dùng LayoutBuilder + OrientationBuilder.
  Widget _buildResponsiveGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;

        return OrientationBuilder(
          builder: (context, orientation) {
            final int columnCount = _calculateColumnCount(
              availableWidth: availableWidth,
              orientation: orientation,
            );

            return GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                // mainAxisExtent: cố định chiều cao mỗi cell = 120px.
                // Đủ chứa ảnh 105px + card elevation/padding trên dưới.
                // Không dùng childAspectRatio khi đã dùng mainAxisExtent.
                mainAxisExtent: 120,
              ),
              itemCount: _displayedProducts.length,
              itemBuilder: (context, index) {
                final product = _displayedProducts[index];
                return ProductCard(
                  product: product,
                  // Khi nhấn: thông báo lên MainScreen qua callback
                  onTap: () => widget.onProductSelected(product),
                );
              },
            );
          },
        );
      },
    );
  }

  /// Tính số cột theo chiều rộng và hướng màn hình.
  ///
  /// - width <= 500 + Portrait  → 1 cột
  /// - width <= 500 + Landscape → 2 cột
  /// - width > 500  + Portrait  → 2 cột
  /// - width > 500  + Landscape → 3 cột
  int _calculateColumnCount({
    required double availableWidth,
    required Orientation orientation,
  }) {
    if (availableWidth <= 500) {
      return orientation == Orientation.portrait ? 1 : 2;
    } else {
      return orientation == Orientation.portrait ? 2 : 3;
    }
  }
}
