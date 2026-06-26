import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

import '../../providers/app_state.dart';
import '../../models/product.dart';

class AdminCreateProductScreen extends StatefulWidget {
  const AdminCreateProductScreen({super.key});

  @override
  State<AdminCreateProductScreen> createState() => _AdminCreateProductScreenState();
}

class _AdminCreateProductScreenState extends State<AdminCreateProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _materialController = TextEditingController();
  final _descController = TextEditingController();

  int? _selectedCategoryId;
  String _selectedElasticity = 'Co giãn nhẹ';
  bool _isSellable = true; // "Cho phép bán ngay"
  bool _isSaving = false;
  bool _allowPop = false;

  // Swatch color variables
  String _selectedSwatchColor = 'Đất nung';

  // List of product image URLs uploaded to Supabase Storage
  final List<String> _imageUrls = [];

  // List of variant row maps
  final List<Map<String, dynamic>> _variantsList = [];

  @override
  void initState() {
    super.initState();
    
    // Set default category from AppState if available
    final appState = Provider.of<AppState>(context, listen: false);
    if (appState.categories.isNotEmpty) {
      _selectedCategoryId = appState.categories.first.id;
    }

    // Add first empty variant row by default
    _addVariantRow();
  }

  void _addVariantRow() {
    _variantsList.add({
      'size': TextEditingController(text: 'L'),
      'color': TextEditingController(text: 'Đất nung'),
      'stock': TextEditingController(text: '10'),
      'height': TextEditingController(),
      'weight': TextEditingController(),
      'bust': TextEditingController(),
      'waist': TextEditingController(),
      'hips': TextEditingController(),
      'arm': TextEditingController(),
      'thigh': TextEditingController(),
      'shoulder': TextEditingController(),
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _materialController.dispose();
    _descController.dispose();
    for (final map in _variantsList) {
      (map['size'] as TextEditingController).dispose();
      (map['color'] as TextEditingController).dispose();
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

  bool _isDirty() {
    if (_nameController.text.trim().isNotEmpty) return true;
    if (_priceController.text.trim().isNotEmpty) return true;
    if (_materialController.text.trim().isNotEmpty) return true;
    if (_descController.text.trim().isNotEmpty) return true;
    if (_selectedElasticity != 'Co giãn nhẹ') return true;
    if (!_isSellable) return true;
    if (_imageUrls.isNotEmpty) return true;

    // Check variants
    for (final map in _variantsList) {
      final size = (map['size'] as TextEditingController).text.trim();
      final height = (map['height'] as TextEditingController).text.trim();
      if (size.isNotEmpty || height.isNotEmpty) return true;
    }
    return false;
  }

  Future<bool> _showDiscardChangesDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hủy bỏ thay đổi?'),
        content: const Text('Mọi thay đổi chưa được lưu sẽ bị mất. Bạn có chắc chắn muốn thoát?'),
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

  Future<void> _pickImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? file = await picker.pickImage(source: ImageSource.gallery);
      if (file == null) return;

      setState(() => _isSaving = true);

      final bytes = await file.readAsBytes();
      final mimeType = file.mimeType ?? 'image/png';
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.name}';

      if (!mounted) return;
      final appState = Provider.of<AppState>(context, listen: false);
      final publicUrl = await appState.uploadProductImage(fileName, bytes, mimeType);

      if (!mounted) return;
      if (publicUrl != null) {
        setState(() {
          _imageUrls.add(publicUrl);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tải hình ảnh lên thành công!'),
            backgroundColor: Color(0xFF914B34),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lỗi khi tải hình ảnh lên server!'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error picking/uploading file: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi tải ảnh: $e\n(Nếu vừa thêm package, vui lòng tắt terminal chạy lại flutter run)'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 7),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn danh mục cho sản phẩm!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    // Build variants list
    final List<ProductVariant> variants = [];
    for (final map in _variantsList) {
      final size = (map['size'] as TextEditingController).text.trim();
      final stockStr = (map['stock'] as TextEditingController).text.trim();
      if (size.isEmpty) continue; // Skip empty rows

      variants.add(ProductVariant(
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

    final double price = double.tryParse(_priceController.text.trim()) ?? 0.0;
    
    // Check if image is uploaded, fallback to default if empty
    final String imageUrl = _imageUrls.isNotEmpty
        ? _imageUrls.first
        : 'https://lh3.googleusercontent.com/aida-public/AB6AXuBMZLI06G_OCh61ngNq_ALPoHiu_X72eXP8kfMxxrhn1ScyyEZB6LEVoZWYS6CSxeB-jCRCg2ql6k6e2Jn2WWJEQtIl-vDCga2fpOP5glDB3YQtjQ-OPAu7AtaU7js8LNtDWnQKdjQybeG2vWkWSLZRiIsn3HnYK7009ZoKA80Jx1G33XGXnny75mdsUPSR8Y12EVx_CAdW2jdNz_GsPEOt1rfxEb5ry51nwe_vph_wJUSu_waRGl9jsAdZgHymeUcB9yYapbKSQ2A';

    final appState = Provider.of<AppState>(context, listen: false);
    final success = await appState.createProductDetails(
      name: _nameController.text.trim(),
      price: price,
      categoryId: _selectedCategoryId!,
      status: _isSellable ? 'active' : 'hidden',
      imageUrl: imageUrl,
      description: _descController.text.trim(),
      material: _materialController.text.trim(),
      elasticity: _selectedElasticity,
      variants: variants,
    );

    if (mounted) {
      setState(() => _isSaving = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thêm sản phẩm mới thành công!'),
            backgroundColor: Color(0xFF914B34),
          ),
        );
        setState(() => _allowPop = true);
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lỗi khi tạo sản phẩm. Vui lòng kiểm tra và thử lại!'),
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
      canPop: _allowPop || !_isDirty(),
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final shouldPop = await _showDiscardChangesDialog();
        if (shouldPop && context.mounted) {
          setState(() => _allowPop = true);
          Navigator.of(context).pop(result);
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF8F6),
        appBar: AppBar(
          backgroundColor: const Color(0xFF914B34),
          title: const Text(
            'Thêm sản phẩm mới',
            style: TextStyle(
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
                onPressed: _saveProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF914B34),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  elevation: 0,
                ),
                child: const Text(
                  'Lưu sản phẩm',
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
                      // Section A: Product Images
                      _buildBoxContainer(
                        title: 'Hình Ảnh',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Dashed upload container similar to user image
                            GestureDetector(
                              onTap: _pickImage,
                              behavior: HitTestBehavior.opaque,
                              child: Container(
                                width: double.infinity,
                                height: 160,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFFFDFC),
                                  borderRadius: BorderRadius.all(Radius.circular(8)),
                                ),
                                child: CustomPaint(
                                  painter: DashedBorderPainter(
                                    color: const Color(0xFFD9C1BB),
                                    strokeWidth: 1.2,
                                    gap: 6.0,
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.cloud_upload_outlined,
                                          color: Color(0xFF755047),
                                          size: 40,
                                        ),
                                        const SizedBox(height: 12),
                                        const Text(
                                          'Kéo thả hình ảnh vào đây hoặc',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF211A18),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Chọn tập tin',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF914B34),
                                            decoration: TextDecoration.underline,
                                            decorationColor: const Color(0xFF914B34),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 16),

                            // List of uploaded thumbnails row
                            if (_imageUrls.isNotEmpty) ...[
                              const Text(
                                '* Bấm vào ảnh bất kỳ để đặt làm Ảnh chính (sẽ được đưa lên đầu)',
                                style: TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: Color(0xFF914B34)),
                              ),
                              const SizedBox(height: 8),
                            ],

                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  // Grid list of images
                                  ...List.generate(_imageUrls.length, (index) {
                                    final url = _imageUrls[index];
                                    final bool isFirst = index == 0;

                                    return Container(
                                      margin: const EdgeInsets.only(right: 12),
                                      width: 100,
                                      height: 100,
                                      child: Stack(
                                        children: [
                                          // Thumbnail Image Box
                                          GestureDetector(
                                            onTap: () {
                                              // Move tapped image to front of list (index 0) to make it primary
                                              setState(() {
                                                final temp = _imageUrls.removeAt(index);
                                                _imageUrls.insert(0, temp);
                                              });
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: isFirst ? const Color(0xFF914B34) : const Color(0xFFD9C1BB),
                                                  width: isFirst ? 3.0 : 1.0,
                                                ),
                                                image: DecorationImage(
                                                  image: NetworkImage(url),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Cover/Primary Image Badge Indicator
                                          if (isFirst)
                                            Positioned(
                                              bottom: 0,
                                              left: 0,
                                              right: 0,
                                              child: Container(
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFF914B34),
                                                  borderRadius: BorderRadius.only(
                                                    bottomLeft: Radius.circular(5),
                                                    bottomRight: Radius.circular(5),
                                                  ),
                                                ),
                                                padding: const EdgeInsets.symmetric(vertical: 2),
                                                alignment: Alignment.center,
                                                child: const Text(
                                                  'Ảnh chính',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),

                                          // Hover/Click Delete Circle Button
                                          Positioned(
                                            top: 4,
                                            right: 4,
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  _imageUrls.removeAt(index);
                                                });
                                              },
                                              child: Container(
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                padding: const EdgeInsets.all(2),
                                                child: const Icon(
                                                  Icons.close,
                                                  size: 14,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),

                                  // Plus Dashed Photo Picker Button at the end of the row
                                  GestureDetector(
                                    onTap: _pickImage,
                                    behavior: HitTestBehavior.opaque,
                                    child: Container(
                                      width: 100,
                                      height: 100,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFFFFDFC),
                                        borderRadius: BorderRadius.all(Radius.circular(8)),
                                      ),
                                      child: CustomPaint(
                                        painter: DashedBorderPainter(
                                          color: const Color(0xFFD9C1BB),
                                          strokeWidth: 1.0,
                                          gap: 5.0,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.add_photo_alternate_outlined,
                                            color: Color(0xFF755047),
                                            size: 28,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Section B: Choose Colors
                      _buildBoxContainer(
                        title: 'Chọn màu sắc',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _buildColorSwatch('Đất nung', const Color(0xFF914B34)),
                                const SizedBox(width: 16),
                                _buildColorSwatch('Xanh ngọc', const Color(0xFF2A6767)),
                                const SizedBox(width: 16),
                                _buildColorSwatch('Đen', const Color(0xFF313030)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Tính năng thêm bảng màu sắc mới đang được phát triển.')),
                                );
                              },
                              child: const Text(
                                '+ Thêm màu mới',
                                style: TextStyle(fontSize: 12, color: Color(0xFF914B34), fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Section C: General Info
                      _buildBoxContainer(
                        title: 'Thông tin chung',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildTextField(
                              label: 'Tên Sản Phẩm *',
                              controller: _nameController,
                              validator: (v) => v == null || v.trim().isEmpty ? 'Tên sản phẩm không được trống' : null,
                            ),
                            const SizedBox(height: 12),
                            _buildTextField(
                              label: 'Giá (VND) *',
                              controller: _priceController,
                              keyboardType: TextInputType.number,
                              validator: (v) => v == null || double.tryParse(v.trim()) == null ? 'Vui lòng nhập giá tiền hợp lệ' : null,
                            ),
                            const SizedBox(height: 12),
                            DropdownButtonFormField<int>(
                              value: _selectedCategoryId,
                              decoration: const InputDecoration(
                                labelText: 'Danh mục *',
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
                            DropdownButtonFormField<String>(
                              value: _selectedElasticity,
                              decoration: const InputDecoration(
                                labelText: 'Độ co giãn *',
                                labelStyle: TextStyle(fontSize: 12, color: Color(0xFF914B34)),
                                border: OutlineInputBorder(),
                              ),
                              style: const TextStyle(fontSize: 13, color: Colors.black),
                              items: const [
                                DropdownMenuItem(value: 'Không co giãn', child: Text('Không co giãn')),
                                DropdownMenuItem(value: 'Co giãn nhẹ', child: Text('Co giãn nhẹ')),
                                DropdownMenuItem(value: 'Co giãn 4 chiều', child: Text('Co giãn 4 chiều')),
                              ],
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedElasticity = val);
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

                      // Section D: Sizing Table
                      _buildBoxContainer(
                        title: 'Quản lý Kích cỡ & Tồn kho',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Table(
                                defaultColumnWidth: const FixedColumnWidth(100),
                                columnWidths: const {
                                  0: FixedColumnWidth(80), // Size (shorter)
                                  1: FixedColumnWidth(90), // Color (shorter)
                                  2: FixedColumnWidth(70), // Stock (shorter)
                                  11: FixedColumnWidth(40), // Delete button
                                },
                                border: TableBorder.all(color: const Color(0xFFD9C1BB), width: 0.5, borderRadius: BorderRadius.circular(6)),
                                children: [
                                  TableRow(
                                    decoration: const BoxDecoration(color: Color(0xFFF4E5E1)),
                                    children: [
                                      _buildTableHeaderCell('SIZE'),
                                      _buildTableHeaderCell('MÀU SẮC'),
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
                                  ...List.generate(_variantsList.length, (index) {
                                    final map = _variantsList[index];
                                    return TableRow(
                                      children: [
                                        _buildSizeDropdownCell(map['size']),
                                        _buildTableInputCell(map['color']),
                                        _buildTableInputCell(map['stock'], keyboardType: TextInputType.number),
                                        _buildTableInputCell(map['height'], hintText: '160-170'),
                                        _buildTableInputCell(map['weight'], hintText: '60-70'),
                                        _buildTableInputCell(map['bust'], hintText: '90-95'),
                                        _buildTableInputCell(map['waist'], hintText: '75-80'),
                                        _buildTableInputCell(map['hips'], hintText: '95-100'),
                                        _buildTableInputCell(map['arm'], hintText: '30-32'),
                                        _buildTableInputCell(map['thigh'], hintText: '50-55'),
                                        _buildTableInputCell(map['shoulder'], hintText: '38-40'),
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

                      // Section E: Display/Sale Status
                      _buildBoxContainer(
                        title: 'Trạng thái bán',
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cho phép bán ngay',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF211A18)),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Cho phép khách hàng xem và mua sản phẩm này trên cửa hàng.',
                                    style: TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _isSellable,
                              activeColor: const Color(0xFF914B34),
                              onChanged: (val) {
                                setState(() => _isSellable = val);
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

  Widget _buildColorSwatch(String name, Color color) {
    final bool isSelected = _selectedSwatchColor == name;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSwatchColor = name;
        });
      },
      child: Column(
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
      ),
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

  Widget _buildTableInputCell(
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SizedBox(
        height: 30,
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11),
          decoration: InputDecoration(
            isDense: true,
            hintText: hintText,
            hintStyle: const TextStyle(fontSize: 10, color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            border: const OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD9C1BB), width: 0.5)),
          ),
        ),
      ),
    );
  }

  static const List<String> _standardSizes = ['L', 'XL', '2XL', '3XL', '4XL', '5XL'];

  Widget _buildSizeDropdownCell(TextEditingController controller) {
    final String currentVal = controller.text.trim();
    final List<String> items = List.from(_standardSizes);
    if (currentVal.isNotEmpty && !items.contains(currentVal)) {
      items.insert(0, currentVal); 
    } else if (currentVal.isEmpty && items.isNotEmpty) {
      controller.text = items.first;
    }

    final String selectedVal = controller.text.isEmpty ? items.first : controller.text;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SizedBox(
        height: 30,
        child: DropdownButtonHideUnderline(
          child: DropdownButtonFormField<String>(
            value: selectedVal,
            isDense: true,
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down, size: 16),
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.only(left: 4, right: 0, top: 6, bottom: 6),
              border: OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD9C1BB), width: 0.5)),
            ),
            style: const TextStyle(fontSize: 11, color: Colors.black),
            items: items.map((size) {
              return DropdownMenuItem<String>(
                value: size,
                child: Text(
                  size,
                  style: const TextStyle(fontSize: 11),
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() {
                  controller.text = val;
                });
              }
            },
          ),
        ),
      ),
    );
  }
}

// Custom Painter to draw a dashed border around the upload container
class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DashedBorderPainter({
    this.color = const Color(0xFFD9C1BB),
    this.strokeWidth = 1.0,
    this.gap = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(8),
    ));

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final length = gap;
        if (draw) {
          canvas.drawPath(
            metric.extractPath(distance, distance + length),
            paint,
          );
        }
        distance += length;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
