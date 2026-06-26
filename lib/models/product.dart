class ProductVariant {
  final String size;
  final int stock;
  final String heightRange;
  final String weightRange;
  final String bustRange;
  final String waistRange;
  final String hipsRange;
  final String armRange;
  final String thighRange;
  final String shoulderRange;

  ProductVariant({
    required this.size,
    required this.stock,
    required this.heightRange,
    required this.weightRange,
    required this.bustRange,
    required this.waistRange,
    required this.hipsRange,
    required this.armRange,
    required this.thighRange,
    required this.shoulderRange,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> map) {
    return ProductVariant(
      size: map['size'] as String? ?? '',
      stock: map['stock'] as int? ?? 0,
      heightRange: map['height_range'] as String? ?? '',
      weightRange: map['weight_range'] as String? ?? '',
      bustRange: map['bust_range'] as String? ?? '',
      waistRange: map['waist_range'] as String? ?? '',
      hipsRange: map['hips_range'] as String? ?? '',
      armRange: map['arm_range'] as String? ?? '',
      thighRange: map['thigh_range'] as String? ?? '',
      shoulderRange: map['shoulder_range'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'size': size,
      'stock': stock,
      'height_range': heightRange,
      'weight_range': weightRange,
      'bust_range': bustRange,
      'waist_range': waistRange,
      'hips_range': hipsRange,
      'arm_range': armRange,
      'thigh_range': thighRange,
      'shoulder_range': shoulderRange,
    };
  }
}

class Product {
  final int id;
  final String name;
  final double price;
  final int categoryId;
  final String categoryName;
  final String status; // 'active' (Đang bán) or 'hidden' (Tạm ẩn)
  final String imageUrl;
  final String description;
  final String material;
  final String elasticity;
  final List<ProductVariant> variants;
  final DateTime? createdAt;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.status,
    required this.imageUrl,
    required this.description,
    required this.material,
    required this.elasticity,
    required this.variants,
    this.createdAt,
  });

  int get totalStock => variants.fold(0, (sum, item) => sum + item.stock);

  factory Product.fromMap(Map<String, dynamic> map, List<ProductVariant> variants) {
    return Product(
      id: map['id'] as int,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      categoryId: map['category_id'] as int? ?? 0,
      categoryName: map['category_name'] as String? ?? '',
      status: map['status'] as String? ?? 'active',
      imageUrl: map['image_url'] as String? ?? '',
      description: map['description'] as String? ?? '',
      material: map['material'] as String? ?? '',
      elasticity: map['elasticity'] as String? ?? 'Co giãn nhẹ',
      variants: variants,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : DateTime.now(),
    );
  }
}
