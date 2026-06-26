import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_state.dart';
import '../../models/product.dart';


class AdminProductDetailScreen extends StatefulWidget {
  final Product product;
  const AdminProductDetailScreen({super.key, required this.product});

  @override
  State<AdminProductDetailScreen> createState() => _AdminProductDetailScreenState();
}

class _AdminProductDetailScreenState extends State<AdminProductDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _materialController;
  late TextEditingController _descController;
  
  late int _selectedCategoryId;
  late bool _isDeactivated;
  
  // List to hold local variants controller map
  final List<Map<String, dynamic>> _variantsList = [];
  bool _isSaving = false;
  bool _allowPop = false;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    
    _nameController = TextEditingController(text: p.name);
    _priceController = TextEditingController(text: p.price.toStringAsFixed(0));
    _materialController = TextEditingController(text: p.material);
    _descController = TextEditingController(text: p.description);
    _selectedCategoryId = p.categoryId;
    _isDeactivated = p.status == 'hidden';

    // Populate variants
    for (final v in p.variants) {
      _addVariantRow(v);
    }

    _nameController.addListener(_onNameChanged);
  }

  void _onNameChanged() {
    if (mounted) setState(() {});
  }

  void _addVariantRow([ProductVariant? v]) {
    _variantsList.add({
      'size': TextEditingController(text: v?.size ?? ''),
      'stock': TextEditingController(text: v != null ? v.stock.toString() : '0'),
      'height': TextEditingController(text: v?.heightRange ?? ''),
      'weight': TextEditingController(text: v?.weightRange ?? ''),
      'bust': TextEditingController(text: v?.bustRange ?? ''),
      'waist': TextEditingController(text: v?.waistRange ?? ''),
      'hips': TextEditingController(text: v?.hipsRange ?? ''),
      'arm': TextEditingController(text: v?.armRange ?? ''),
      'thigh': TextEditingController(text: v?.thighRange ?? ''),
      'shoulder': TextEditingController(text: v?.shoulderRange ?? ''),
    });
  }

  @override
  void dispose() {
    _nameController.removeListener(_onNameChanged);
    _nameController.dispose();
    _priceController.dispose();
    _materialController.dispose();
    _descController.dispose();
    for (final map in _variantsList) {
      (map['size'] as TextEditingController).dispose();
      (map['stock'] as TextEditingController).dispose();
      (map['height'] as TextEditingController).dispose();
      (map['weight'] as TextEditingController).dispose();
      (map['bust'] as TextEditingController).dispose();
      (map['waist'] as TextEditingController).dispose();
      (map['hips'] as TextEditingController).dispose();
      (map['arm'] as TextEditingController).dispose();
      (map['thigh'] as TextEditingController).dispose();
      (map['shoulder'] as TextEditingController).dispose();
    }
    super.dispose();
  }

  bool _hasUnsavedChanges() {
    final p = widget.product;
    
    // 1. Basic product info
    if (_nameController.text.trim() != p.name) return true;
    
    // Price: compare string value or numeric value
    final originalPriceStr = p.price.toStringAsFixed(0);
    if (_priceController.text.trim() != originalPriceStr) return true;
    
    if (_materialController.text.trim() != p.material) return true;
    if (_descController.text.trim() != p.description) return true;
    if (_selectedCategoryId != p.categoryId) return true;
    
    final originalIsDeactivated = p.status == 'hidden';
    if (_isDeactivated != originalIsDeactivated) return true;
    
    // 2. Variants comparison
    final List<Map<String, String>> currentActiveVariants = [];
    for (final map in _variantsList) {
      final size = (map['size'] as TextEditingController).text.trim();
      final stock = (map['stock'] as TextEditingController).text.trim();
      final height = (map['height'] as TextEditingController).text.trim();
      final weight = (map['weight'] as TextEditingController).text.trim();
      final bust = (map['bust'] as TextEditingController).text.trim();
      final waist = (map['waist'] as TextEditingController).text.trim();
      final hips = (map['hips'] as TextEditingController).text.trim();
      final arm = (map['arm'] as TextEditingController).text.trim();
      final thigh = (map['thigh'] as TextEditingController).text.trim();
      final shoulder = (map['shoulder'] as TextEditingController).text.trim();
      
      if (size.isEmpty) continue;
      
      currentActiveVariants.add({
        'size': size,
        'stock': stock,
        'height': height,
        'weight': weight,
        'bust': bust,
        'waist': waist,
        'hips': hips,
        'arm': arm,
        'thigh': thigh,
        'shoulder': shoulder,
      });
    }
    
    if (currentActiveVariants.length != p.variants.length) return true;
    
    for (int i = 0; i < p.variants.length; i++) {
      final original = p.variants[i];
      final current = currentActiveVariants[i];
      
      if (current['size'] != original.size) return true;
      if (current['stock'] != original.stock.toString()) return true;
      if (current['height'] != original.heightRange) return true;
      if (current['weight'] != original.weightRange) return true;
      if (current['bust'] != original.bustRange) return true;
      if (current['waist'] != original.waistRange) return true;
      if (current['hips'] != original.hipsRange) return true;
      if (current['arm'] != original.armRange) return true;
      if (current['thigh'] != original.thighRange) return true;
      if (current['shoulder'] != original.shoulderRange) return true;
    }
    
    return false;
  }

  Future<bool> _showDiscardChangesDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hủy bỏ thay đổi?'),
        content: const Text('Mọi thay đổi của bạn sẽ không được lưu. Bạn có chắc chắn muốn thoát?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Không', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Có, thoát',
              style: TextStyle(color: Color(0xFF914B34), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // Perform save to Supabase
  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isSaving = true);
    
    // Build new variants list from text fields
    final List<ProductVariant> updatedVariants = [];
    for (final map in _variantsList) {
      final size = (map['size'] as TextEditingController).text.trim();
      final stockStr = (map['stock'] as TextEditingController).text.trim();
      
      if (size.isEmpty) continue; // Skip empty rows

      updatedVariants.add(ProductVariant(
        size: size,
        stock: int.tryParse(stockStr) ?? 0,
        heightRange: (map['height'] as TextEditingController).text.trim(),
        weightRange: (map['weight'] as TextEditingController).text.trim(),
        bustRange: (map['bust'] as TextEditingController).text.trim(),
        waistRange: (map['waist'] as TextEditingController).text.trim(),
        hipsRange: (map['hips'] as TextEditingController).text.trim(),
        armRange: (map['arm'] as TextEditingController).text.trim(),
        thighRange: (map['thigh'] as TextEditingController).text.trim(),
        shoulderRange: (map['shoulder'] as TextEditingController).text.trim(),
      ));
    }

    final double price = double.tryParse(_priceController.text.trim()) ?? widget.product.price;

    final updatedProduct = Product(
      id: widget.product.id,
      name: _nameController.text.trim(),
      price: price,
      categoryId: _selectedCategoryId,
      categoryName: '', // Handled by backend fetch joining category
      status: _isDeactivated ? 'hidden' : 'active',
      imageUrl: widget.product.imageUrl,
      description: _descController.text.trim(),
      material: _materialController.text.trim(),
      elasticity: widget.product.elasticity,
      variants: updatedVariants,
    );

    final appState = Provider.of<AppState>(context, listen: false);
    final success = await appState.saveProductDetails(updatedProduct, updatedVariants);

    if (mounted) {
      setState(() => _isSaving = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lưu thay đổi sản phẩm thành công!'),
            backgroundColor: Color(0xFF914B34),
          ),
        );
        setState(() {
          _allowPop = true;
        });
        Navigator.pop(context); // Go back to list page
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã xảy ra lỗi khi lưu thay đổi. Vui lòng thử lại!'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return PopScope<Object?>(
      canPop: _allowPop || !_hasUnsavedChanges(),
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final shouldPop = await _showDiscardChangesDialog();
        if (shouldPop && context.mounted) {
          setState(() {
            _allowPop = true;
          });
          Navigator.of(context).pop(result);
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8F6),
        appBar: AppBar(
          backgroundColor: const Color(0xFF914B34),
          title: Text(
            _nameController.text.trim().isEmpty ? widget.product.name : _nameController.text.trim(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Playfair Display',
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF914B34),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  elevation: 0,
                ),
                child: const Text(
                  'Lưu thay đổi',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
        body: _isSaving
            ? const Center(child: CircularProgressIndicator(color: Color(0xFF914B34)))
            : Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Screen header details
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _nameController.text.trim().isEmpty ? widget.product.name : _nameController.text.trim(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF211A18)),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Product ID: #CF-${widget.product.id}',
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                    // Section 1: Product Images
                    _buildBoxContainer(
                      title: 'Hình ảnh sản phẩm',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: SizedBox(
                                  width: 100,
                                  height: 120,
                                  child: Image.network(
                                    widget.product.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      color: Colors.grey[200],
                                      child: const Icon(Icons.image, color: Colors.grey),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Grid of dummy sub-images
                              Expanded(
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    _buildThumbnailMock(widget.product.imageUrl),
                                    _buildThumbnailMock(widget.product.imageUrl),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.add_a_photo_outlined, size: 16, color: Color(0xFF914B34)),
                            label: const Text('+ TẢI LÊN HÌNH ẢNH MỚI', style: TextStyle(fontSize: 11, color: Color(0xFF914B34), fontWeight: FontWeight.bold)),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF914B34), style: BorderStyle.solid),
                              minimumSize: const Size(double.infinity, 44),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Section 2: Choose colors
                    _buildBoxContainer(
                      title: 'Chọn màu sắc',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _buildColorSwatch(const Color(0xFF914B34), 'Đất nung', true),
                              const SizedBox(width: 16),
                              _buildColorSwatch(const Color(0xFF2A6767), 'Xanh ngọc', false),
                              const SizedBox(width: 16),
                              _buildColorSwatch(const Color(0xFF313030), 'Đen', false),
                            ],
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () {},
                            child: const Text(
                              '+ Thêm màu mới',
                              style: TextStyle(fontSize: 12, color: Color(0xFF914B34), fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Section 3: General Info
                    _buildBoxContainer(
                      title: 'Thông tin chung',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTextField(
                            label: 'Tên Sản Phẩm',
                            controller: _nameController,
                            validator: (v) => v == null || v.trim().isEmpty ? 'Tên sản phẩm không được trống' : null,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            label: 'Giá (đ)',
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            validator: (v) => v == null || double.tryParse(v.trim()) == null ? 'Vui lòng nhập giá tiền hợp lệ' : null,
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<int>(
                            value: _selectedCategoryId,
                            decoration: const InputDecoration(
                              labelText: 'Danh mục',
                              labelStyle: TextStyle(fontSize: 12, color: Color(0xFF914B34)),
                              border: OutlineInputBorder(),
                            ),
                            style: const TextStyle(fontSize: 13, color: Colors.black),
                            items: appState.categories.map((cat) {
                              return DropdownMenuItem<int>(
                                value: cat.id,
                                child: Text(cat.name),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _selectedCategoryId = val);
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            label: 'Chất liệu',
                            controller: _materialController,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            label: 'Mô tả chi tiết',
                            controller: _descController,
                            maxLines: 4,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Section 4: Size and Stock Management Table
                    _buildBoxContainer(
                      title: 'Quản lý Kích cỡ & Tồn kho',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Sizing Table with horizontal scroll support to avoid overflows
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Table(
                              defaultColumnWidth: const FixedColumnWidth(100),
                              columnWidths: const {
                                0: FixedColumnWidth(60), // Size (shorter)
                                1: FixedColumnWidth(70), // Stock (shorter)
                                10: FixedColumnWidth(40), // Delete button
                              },
                              border: TableBorder.all(color: const Color(0xFFD9C1BB), width: 0.5, borderRadius: BorderRadius.circular(6)),
                              children: [
                                // Sizing Table Header
                                TableRow(
                                  decoration: const BoxDecoration(color: Color(0xFFF4E5E1)),
                                  children: [
                                    _buildTableHeaderCell('SIZE'),
                                    _buildTableHeaderCell('TỒN KHO'),
                                    _buildTableHeaderCell('CAO (CM)'),
                                    _buildTableHeaderCell('NẶNG (KG)'),
                                    _buildTableHeaderCell('VÒNG 1 (CM)'),
                                    _buildTableHeaderCell('VÒNG 2 (CM)'),
                                    _buildTableHeaderCell('VÒNG 3 (CM)'),
                                    _buildTableHeaderCell('BẮP TAY (CM)'),
                                    _buildTableHeaderCell('VÒNG ĐÙI (CM)'),
                                    _buildTableHeaderCell('RỘNG VAI (CM)'),
                                    _buildTableHeaderCell('XÓA'),
                                  ],
                                ),
                                // Size Variant Data Rows
                                ...List.generate(_variantsList.length, (index) {
                                  final map = _variantsList[index];
                                  return TableRow(
                                    children: [
                                      _buildTableInputCell(map['size']),
                                      _buildTableInputCell(map['stock'], keyboardType: TextInputType.number),
                                      _buildTableInputCell(map['height']),
                                      _buildTableInputCell(map['weight']),
                                      _buildTableInputCell(map['bust']),
                                      _buildTableInputCell(map['waist']),
                                      _buildTableInputCell(map['hips']),
                                      _buildTableInputCell(map['arm']),
                                      _buildTableInputCell(map['thigh']),
                                      _buildTableInputCell(map['shoulder']),
                                      Container(
                                        height: 38,
                                        alignment: Alignment.center,
                                        child: IconButton(
                                          icon: const Icon(Icons.delete_outline, color: Colors.red, size: 18),
                                          onPressed: () {
                                            setState(() {
                                              _variantsList.removeAt(index);
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  _addVariantRow();
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xFF914B34)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text(
                                '+ THÊM KÍCH CỠ MỚI',
                                style: TextStyle(color: Color(0xFF914B34), fontWeight: FontWeight.bold, fontSize: 11),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Section 5: Deactivate
                    _buildBoxContainer(
                      title: 'Vô hiệu hóa sản phẩm',
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tạm ẩn sản phẩm',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF211A18)),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Tạm ẩn sản phẩm khỏi khách hàng. Dữ liệu vẫn được giữ lại.',
                                  style: TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _isDeactivated,
                            activeColor: const Color(0xFF914B34),
                            onChanged: (val) {
                              setState(() => _isDeactivated = val);
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
      ),
    );
  }

  Widget _buildBoxContainer({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD9C1BB).withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF54433E),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildThumbnailMock(String url) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFD9C1BB)),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildColorSwatch(Color color, String name, bool isSelected) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(color: const Color(0xFF914B34), width: 3)
                : Border.all(color: Colors.grey.shade300),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: TextStyle(
            fontSize: 11,
            color: isSelected ? const Color(0xFF914B34) : const Color(0xFF54433E),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 12, color: Color(0xFF914B34)),
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      style: const TextStyle(fontSize: 13),
    );
  }

  Widget _buildTableHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF551D09)),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTableInputCell(TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SizedBox(
        height: 30,
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11),
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            border: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD9C1BB), width: 0.5)),
          ),
        ),
      ),
    );
  }
}
