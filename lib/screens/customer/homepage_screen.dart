import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/app_state.dart';
import '../../models/product.dart';


class CustomerHomepageScreen extends StatefulWidget {
  const CustomerHomepageScreen({super.key});

  @override
  State<CustomerHomepageScreen> createState() => _CustomerHomepageScreenState();
}

class _CustomerHomepageScreenState extends State<CustomerHomepageScreen> {
  int _currentNavIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load categories and products when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = Provider.of<AppState>(context, listen: false);
      appState.loadCategories();
      appState.loadCustomerProducts();
    });
  }

  String _formatPrice(double price) {
    final formatter = NumberFormat('#,###', 'vi_VN');
    return '${formatter.format(price)}đ';
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F8), // Warm beige background
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF54433E)),
          onPressed: () {},
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Flexible(
              child: Text(
                'CurveFit',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color(0xFF914B34), // Terracotta
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF0EDED),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Khách hàng',
                style: TextStyle(fontSize: 10, color: Color(0xFF54433E), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          // Switch to Admin Role Button
          TextButton.icon(
            onPressed: () {
              appState.setRole('admin');
            },
            icon: const Icon(Icons.admin_panel_settings, size: 18, color: Color(0xFF914B34)),
            label: const Text(
              'Admin',
              style: TextStyle(color: Color(0xFF914B34), fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF54433E)),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await appState.loadCustomerProducts();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFE5E2E1),
                      radius: 16,
                      child: Icon(Icons.person_outline, size: 18, color: Color(0xFF54433E)),
                    ),
                    const SizedBox(width: 8),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(color: Color(0xFF54433E), fontSize: 14),
                        children: [
                          TextSpan(text: 'Xin chào, '),
                          TextSpan(
                            text: 'Minh',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Hero Banner
              _buildHeroSection(),

              // Categories Section
              _buildCategoriesSection(appState),

              // Products Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Gợi ý cho bạn',
                            style: TextStyle(
                              fontFamily: 'Playfair Display',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1C1B1B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              const Icon(Icons.check_circle_outline, size: 14, color: Color(0xFF2A6767)),
                              const SizedBox(width: 4),
                              const Text(
                                'Dựa trên hồ sơ Smart Size của bạn',
                                style: TextStyle(fontSize: 12, color: Color(0xFF54433E)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Xem tất cả',
                        style: TextStyle(color: Color(0xFF914B34), fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              // Products Grid
              _buildProductsGrid(appState),

              // Smart Size Banner
              _buildSmartSizeBanner(),

              const SizedBox(height: 80), // Space for bottom bar
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: NetworkImage(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC9UvbpR3xwggdXcB9bfdaRtZosVjRu4ajXEHxIhhKKb1x0NT7NBt8jnlgXNUwlrNN01xMpbh3jhskwZLrQVDkAcw851VaNBcFz8Qr3zhgnlU2TLxDR0llGonJvmS1KLVrLd-pTg8LoM5GQ9TJ_UPUieONZjU9BPd_W27BGuip_emlS9xbO091kKlq0Jr7CAWjhVjWVmm7PTmA_wUPdB3MfkqJOMRnclQE-3GuR8OB60PD0NId6Yu2Iyk5Z5WDNheFR54KzsnLyMtQ',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.65),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Banner Content
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tôn vinh mọi đường cong',
                  style: TextStyle(
                    fontFamily: 'Playfair Display',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Sự vừa vặn chính xác kết hợp với phong cách cao cấp. Khám phá Smart Size.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF914B34),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 0,
                  ),
                  child: const Text(
                    'MUA NGAY BỘ SƯU TẬP',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(AppState appState) {
    if (appState.isLoadingCategories) {
      return const SizedBox(
        height: 120,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF914B34)),
        ),
      );
    }

    final categories = appState.categories;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            'Mua sắm theo danh mục',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C1B1B),
            ),
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: categories.length + 1,
            itemBuilder: (context, index) {
              final isAll = index == 0;
              final category = isAll ? null : categories[index - 1];
              final isSelected = isAll
                  ? appState.selectedCategoryCustomer == null
                  : appState.selectedCategoryCustomer == category?.id;

              // Setup local category icons/images
              String label = isAll ? 'Tất cả' : category!.name;
              String imageUrl = '';

              if (!isAll) {
                if (category!.slug == 'ao') {
                  imageUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuBMZLI06G_OCh61ngNq_ALPoHiu_X72eXP8kfMxxrhn1ScyyEZB6LEVoZWYS6CSxeB-jCRCg2ql6k6e2Jn2WWJEQtIl-vDCga2fpOP5glDB3YQtjQ-OPAu7AtaU7js8LNtDWnQKdjQybeG2vWkWSLZRiIsn3HnYK7009ZoKA80Jx1G33XGXnny75mdsUPSR8Y12EVx_CAdW2jdNz_GsPEOt1rfxEb5ry51nwe_vph_wJUSu_waRGl9jsAdZgHymeUcB9yYapbKSQ2A';
                } else if (category.slug == 'quan') {
                  imageUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuB2_VzZQCBOW-ChrP7vK1_npcR7eMWiNIdGJXWL04-BECwg34k2uLE1qzgsOB4SrJoIva3PzKb1LXxKFoEzOF__kSMZXaqUda9aEmOx4ButzysPlzeA8FSv4ImC7AYbLPLWXLQUY8eeffOofcCquqbbYRzg2GJIVFGUxK2KRl_1uSrWSAJ0wn51bR9400lNCZzZCnMaMpEaskxahBhhPt6hef7l-Eoxw8_jQdUnza5Vuz06VSqYVDqy5Q_krx53rCt5oBFEAsLovLY';
                } else if (category.slug == 'vay') {
                  imageUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuCh0s84Rf7hG9Ls9i3B7EayN2kpRNLJDyvoKDZiHFf-G4v8qQo3KCRRytLYxwDzNcf09CHyM-uVp0gMN-E0L2jUQnEZUUU3pHuPSOzlMwjXbLTw4j--ZOh2fISYX3BXl2aNXEU8jhUlEh8jW4DoUYvuEymbCr54vNg698Aj645G0M4kTYPN1AdRZjOc5yHc19qzfxSJc4Z3Z444DHnbIMCwXR3gghs82ZnJ5mYlvammsmfhxscs9dg4svvojDPRVVnpa0AbgBZwplE';
                } else if (category.slug == 'activewear') {
                  imageUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuD7I04giMz1iUX1sgbXTcONxxBLXnFnduXHfTUweXrDmh0Z2I3r0gmC8v31-Wd8mtVbwg0XcWjC5tivsoaDah4d_2VV0YuPXrpyYRLNO-KQq7pG5TqPgHt8kep0uStLsMlh_-Zmr9MXGLFuYfeGv_pp1JNS71ribDGb8EEhUP-mWeXU0wgD2lM1IeMwBe0uBFJPF5pIbp_Vx464BhkBmBQxeGcirejj9Fa3r01K7_UaKjyjkDi2-BBY_v86n02uRt5rnvOHJeihrvQ';
                }
              }

              return GestureDetector(
                onTap: () {
                  appState.setCategoryCustomer(isAll ? null : category?.id);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? const Color(0xFF914B34) : const Color(0xFFEAE7E7),
                          border: isSelected
                              ? Border.all(color: const Color(0xFF914B34), width: 2)
                              : null,
                          image: imageUrl.isNotEmpty
                              ? DecorationImage(
                                  image: NetworkImage(imageUrl),
                                  fit: BoxFit.cover,
                                  colorFilter: isSelected
                                      ? ColorFilter.mode(Colors.black.withOpacity(0.15), BlendMode.darken)
                                      : null,
                                )
                              : null,
                        ),
                        child: isAll
                            ? Icon(
                                Icons.grid_view,
                                color: isSelected ? Colors.white : const Color(0xFF54433E),
                              )
                            : imageUrl.isEmpty
                                ? Center(
                                    child: Text(
                                      label.substring(0, 1),
                                      style: TextStyle(
                                        color: isSelected ? Colors.white : const Color(0xFF54433E),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                : null,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? const Color(0xFF914B34) : const Color(0xFF54433E),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductsGrid(AppState appState) {
    if (appState.isLoadingCustomer) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF914B34)),
        ),
      );
    }

    final products = appState.customerProducts;

    if (products.isEmpty) {
      return const SizedBox(
        height: 150,
        child: Center(
          child: Text(
            'Không có sản phẩm nào phù hợp.',
            style: TextStyle(color: Color(0xFF86736D)),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.42,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return _buildProductCard(product, appState);
        },
      ),
    );
  }

  Widget _buildProductCard(Product product, AppState appState) {
    // Generate dummy matches and recommendation size based on ID to simulate premium Smart Size feature
    final matchPercentage = 85 + (product.id * 3) % 15; // 85% to 99%
    final sizes = product.variants.map((v) => v.size).toList();
    final recSize = sizes.isNotEmpty ? sizes[sizes.length ~/ 2] : '3XL';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image and Tag
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: AspectRatio(
                  aspectRatio: 3 / 3.6,
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFE5E2E1),
                        child: const Icon(Icons.image, color: Colors.white, size: 40),
                      );
                    },
                  ),
                ),
              ),
              // Match tag
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A6767), // Tertiary
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle, size: 10, color: Colors.white),
                      const SizedBox(width: 3),
                      Text(
                        '$matchPercentage% Match',
                        style: const TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Details
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Size Chips
                SizedBox(
                  height: 22,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: product.variants.length,
                    itemBuilder: (context, idx) {
                      final v = product.variants[idx];
                      final isRec = v.size == recSize;
                      return Container(
                        margin: const EdgeInsets.only(right: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        decoration: BoxDecoration(
                          color: isRec ? const Color(0xFF914B34) : Colors.transparent,
                          border: Border.all(
                            color: isRec ? const Color(0xFF914B34) : const Color(0xFFD9C1BB),
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Text(
                            v.size,
                            style: TextStyle(
                              fontSize: 8,
                              color: isRec ? Colors.white : const Color(0xFF54433E),
                              fontWeight: isRec ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 6),
                
                // Suggestions
                Text(
                  '$matchPercentage% Match. Gợi ý: $recSize',
                  style: const TextStyle(fontSize: 10, color: Color(0xFF2A6767), fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),

                // Title
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C1B1B),
                  ),
                ),
                const SizedBox(height: 2),

                // Price
                Text(
                  _formatPrice(product.price),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF914B34),
                  ),
                ),
                const SizedBox(height: 6),

                // Add to Cart Button
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Đã thêm ${product.name} (Gợi ý: $recSize) vào giỏ hàng!'),
                          backgroundColor: const Color(0xFF914B34),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD48166).withOpacity(0.15),
                      foregroundColor: const Color(0xFF551D09),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Thêm vào giỏ',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                // Inventory display
                Center(
                  child: Text(
                    'Tổng tồn: ${product.totalStock}',
                    style: const TextStyle(fontSize: 9, color: Color(0xFF86736D)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmartSizeBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4E5E1), // surface-container-high
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Banner Image preview
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 50,
              height: 50,
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuC9UvbpR3xwggdXcB9bfdaRtZosVjRu4ajXEHxIhhKKb1x0NT7NBt8jnlgXNUwlrNN01xMpbh3jhskwZLrQVDkAcw851VaNBcFz8Qr3zhgnlU2TLxDR0llGonJvmS1KLVrLd-pTg8LoM5GQ9TJ_UPUieONZjU9BPd_W27BGuip_emlS9xbO091kKlq0Jr7CAWjhVjWVmm7PTmA_wUPdB3MfkqJOMRnclQE-3GuR8OB60PD0NId6Yu2Iyk5Z5WDNheFR54KzsnLyMtQ',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tạo hồ sơ Smart Size',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF211A18),
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () {},
                  child: const Row(
                    children: [
                      Text(
                        'Nhập số đo của bạn',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF914B34),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward, size: 14, color: Color(0xFF914B34)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, spreadRadius: 0, blurRadius: 10),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentNavIndex,
          onTap: (index) {
            setState(() {
              _currentNavIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF914B34),
          unselectedItemColor: const Color(0xFF86736D),
          selectedFontSize: 10,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront),
              label: 'Shop',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.straighten),
              label: 'Fit Check',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
