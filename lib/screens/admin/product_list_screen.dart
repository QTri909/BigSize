import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/app_state.dart';

import 'product_detail_screen.dart';
import 'create_product_screen.dart';

class AdminProductListScreen extends StatefulWidget {
  const AdminProductListScreen({super.key});

  @override
  State<AdminProductListScreen> createState() => _AdminProductListScreenState();
}

class _AdminProductListScreenState extends State<AdminProductListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load categories and products for admin
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = Provider.of<AppState>(context, listen: false);
      appState.loadCategories();
      appState.loadAdminProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatPrice(double price) {
    final formatter = NumberFormat('#,###', 'vi_VN');
    return '${formatter.format(price)}đ';
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F6), // Light warm admin background
      appBar: AppBar(
        backgroundColor: const Color(0xFF914B34), // Admin terracotta header
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: Row(
          children: [
            const Flexible(
              child: Text(
                'CurveFit Admin',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFD48166),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Quản trị',
                style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        actions: [
          // Switch to Customer Role Button
          TextButton.icon(
            onPressed: () {
              appState.setRole('customer');
            },
            icon: const Icon(Icons.storefront, size: 18, color: Colors.white),
            label: const Text(
              'Khách hàng',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sub-Header Info
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Danh mục sản phẩm',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF211A18),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Quản lý kho hàng, giá bán và trạng thái hiển thị.',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF914B34).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Tổng: ${appState.adminProducts.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF914B34),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filters Box
          _buildFilterBar(appState),

          // Product List
          Expanded(
            child: appState.isLoadingAdmin
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF914B34)))
                : _buildAdminProductList(appState),
          ),

          // Footer info
          _buildFooter(appState),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AdminCreateProductScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFF914B34),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('THÊM SẢN PHẨM MỚI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFilterBar(AppState appState) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD9C1BB).withOpacity(0.5)),
      ),
      child: Column(
        children: [
          // Search Input
          TextField(
            controller: _searchController,
            onChanged: (value) {
              appState.setSearchQueryAdmin(value);
            },
            decoration: InputDecoration(
              hintText: 'Tìm kiếm sản phẩm...',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(Icons.search, size: 20, color: Color(0xFF914B34)),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 16),
                      onPressed: () {
                        _searchController.clear();
                        appState.setSearchQueryAdmin('');
                      },
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFD9C1BB)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: const Color(0xFFD9C1BB).withOpacity(0.5)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF914B34)),
              ),
            ),
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 10),

          // Filter Dropdowns
          Row(
            children: [
              // Category filter dropdown
              Expanded(
                child: DropdownButtonFormField<int?>(
                  value: appState.selectedCategoryAdmin,
                  decoration: InputDecoration(
                    labelText: 'Danh mục',
                    labelStyle: const TextStyle(fontSize: 11, color: Color(0xFF914B34)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('Tất cả danh mục', style: TextStyle(fontSize: 12)),
                    ),
                    ...appState.categories.map((cat) {
                      return DropdownMenuItem<int?>(
                        value: cat.id,
                        child: Text(cat.name, style: const TextStyle(fontSize: 12)),
                      );
                    }),
                  ],
                  onChanged: (val) {
                    appState.setCategoryAdmin(val);
                  },
                ),
              ),
              const SizedBox(width: 10),

              // Status filter dropdown
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: appState.selectedStatusAdmin,
                  decoration: InputDecoration(
                    labelText: 'Trạng thái',
                    labelStyle: const TextStyle(fontSize: 11, color: Color(0xFF914B34)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                  items: const [
                    DropdownMenuItem<String>(
                      value: 'all',
                      child: Text('Tất cả trạng thái', style: TextStyle(fontSize: 12)),
                    ),
                    DropdownMenuItem<String>(
                      value: 'active',
                      child: Text('Đang bán', style: TextStyle(fontSize: 12)),
                    ),
                    DropdownMenuItem<String>(
                      value: 'hidden',
                      child: Text('Tạm ẩn', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      appState.setStatusAdmin(val);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAdminProductList(AppState appState) {
    final products = appState.adminProducts;

    if (products.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Không tìm thấy sản phẩm nào.',
              style: TextStyle(color: Color(0xFF86736D), fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 80),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        final isHidden = product.status == 'hidden';

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          color: isHidden ? const Color(0xFFF9F6F5) : Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isHidden ? Colors.grey.shade300 : const Color(0xFFD9C1BB).withOpacity(0.3),
            ),
          ),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AdminProductDetailScreen(product: product),
                ),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  // Product Thumbnail Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 64,
                      height: 64,
                      child: ColorFiltered(
                        colorFilter: isHidden
                            ? const ColorFilter.mode(Colors.grey, BlendMode.saturation)
                            : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.image, color: Colors.white),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Info details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          product.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: isHidden ? Colors.grey[700] : const Color(0xFF211A18),
                            decoration: isHidden ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _formatPrice(product.price),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isHidden ? Colors.grey : const Color(0xFF914B34),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            // Status Badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: isHidden ? Colors.grey[300] : Colors.green[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    isHidden ? Icons.visibility_off : Icons.check_circle,
                                    size: 10,
                                    color: isHidden ? Colors.grey[700] : Colors.green[700],
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    isHidden ? 'Tạm ẩn' : 'Đang bán',
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                      color: isHidden ? Colors.grey[700] : Colors.green[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Stock count
                            Text(
                              'Tồn kho: ${product.totalStock}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF54433E)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Danh mục: ${product.categoryName}',
                              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                            ),
                            if (product.createdAt != null)
                              Text(
                                'Ngày tạo: ${DateFormat('dd/MM/yyyy').format(product.createdAt!)}',
                                style: TextStyle(fontSize: 10, color: Colors.grey[500], fontStyle: FontStyle.italic),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right, color: Color(0xFF86736D)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


  Widget _buildFooter(AppState appState) {
    final count = appState.adminProducts.length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFD9C1BB), width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Hiển thị $count trên $count sản phẩm',
            style: const TextStyle(fontSize: 11, color: Color(0xFF54433E)),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left, size: 20),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.chevron_right, size: 20),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
