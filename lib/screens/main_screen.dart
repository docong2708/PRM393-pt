import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_list_screen.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';

/// Màn hình cha quản lý toàn bộ điều hướng tab.
///
/// Chứa một [BottomNavigationBar] dùng chung cho toàn bộ ứng dụng.
/// Không dùng Navigator.push/pop để chuyển giữa các tab —
/// chỉ thay đổi [_currentIndex] để swap màn hình.
///
/// Luồng khi chọn sản phẩm:
/// 1. [ProductListScreen] gọi callback [_onProductSelected].
/// 2. [MainScreen] lưu [_selectedProduct] và chuyển sang tab index 1.
/// 3. [ProductDetailScreen] nhận [_selectedProduct] và hiển thị.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  /// Index của tab đang được chọn.
  /// 0 = Home, 1 = Product Detail, 2 = Cart
  int _currentIndex = 0;

  /// Sản phẩm đang được xem trong tab Product Detail.
  /// Null khi chưa có sản phẩm nào được chọn.
  Product? _selectedProduct;

  /// Xử lý khi người dùng nhấn vào một sản phẩm trong tab Home:
  /// - Lưu sản phẩm được chọn.
  /// - Chuyển BottomNavigationBar sang tab Product Detail (index 1).
  void _onProductSelected(Product product) {
    setState(() {
      _selectedProduct = product;
      _currentIndex = 1; // Chuyển sang tab Product Detail
    });
  }

  /// Xử lý khi người dùng nhấn vào item trên BottomNavigationBar.
  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  /// Trả về màn hình tương ứng với tab đang chọn.
  ///
  /// Dùng IndexedStack để giữ nguyên state của từng tab
  /// khi chuyển qua lại (ví dụ: giữ kết quả tìm kiếm ở tab Home).
  Widget _buildBody() {
    return IndexedStack(
      index: _currentIndex,
      children: [
        // Tab 0: Home — danh sách sản phẩm
        ProductListScreen(onProductSelected: _onProductSelected),

        // Tab 1: Product Detail — chi tiết sản phẩm được chọn
        ProductDetailScreen(product: _selectedProduct),

        // Tab 2: Cart — giỏ hàng (placeholder)
        const CartScreen(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body: màn hình theo tab đang chọn
      body: _buildBody(),

      // BottomNavigationBar dùng chung — chỉ có 1 instance trong toàn app
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'Product Detail',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
