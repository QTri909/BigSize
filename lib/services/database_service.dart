import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/db_config.dart';
import '../models/category.dart';
import '../models/product.dart';

class DatabaseService {
  Future<void> closeConnection() async {}

  // Fetch all categories via HTTP REST API
  Future<List<Category>> fetchCategories() async {
    try {
      final url = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/categories?select=id,name,slug&order=id.asc');
      final response = await http.get(url, headers: {
        'apikey': DbConfig.anonKey,
        'Authorization': 'Bearer ${DbConfig.anonKey}',
      });

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Category.fromMap(json)).toList();
      } else {
        print('Failed to load categories: ${response.statusCode} - ${response.body}');
        return [];
      }
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  // Fetch products with search and filter parameters via HTTP REST API
  Future<List<Product>> fetchProducts({
    String? search,
    int? categoryId,
    String? status, // 'all', 'active', 'hidden'
  }) async {
    try {
      // Build REST API filters
      String filterParams = 'select=id,name,price,category_id,status,image_url,description,material,elasticity,created_at,categories(name)&order=id.desc';
      
      if (search != null && search.trim().isNotEmpty) {
        filterParams += '&name=ilike.*${Uri.encodeComponent(search.trim())}*';
      }
      
      if (categoryId != null) {
        filterParams += '&category_id=eq.$categoryId';
      }
      
      if (status != null && status != 'all') {
        filterParams += '&status=eq.$status';
      }
      
      final url = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/products?$filterParams');
      final response = await http.get(url, headers: {
        'apikey': DbConfig.anonKey,
        'Authorization': 'Bearer ${DbConfig.anonKey}',
      });

      if (response.statusCode == 200) {
        final List<dynamic> productsData = json.decode(response.body);
        if (productsData.isEmpty) return [];

        final List<int> productIds = productsData.map<int>((p) => p['id'] as int).toList();
        
        // Fetch variants, stocks and sizing ranges for matching products
        final idsListStr = productIds.join(',');
        final variantsUrl = Uri.parse(
          '${DbConfig.supabaseUrl}/rest/v1/product_variants?product_id=in.($idsListStr)'
          '&select=product_id,size,stock,height_range,weight_range,bust_range,waist_range,hips_range,arm_range,thigh_range,shoulder_range'
        );
        
        final variantsResponse = await http.get(variantsUrl, headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
        });

        final Map<int, List<ProductVariant>> variantsMap = {};
        for (final id in productIds) {
          variantsMap[id] = [];
        }

        if (variantsResponse.statusCode == 200) {
          final List<dynamic> variantsData = json.decode(variantsResponse.body);
          for (final jsonMap in variantsData) {
            final pId = jsonMap['product_id'] as int;
            if (variantsMap.containsKey(pId)) {
              variantsMap[pId]!.add(ProductVariant.fromMap(jsonMap));
            }
          }
        }

        // Combine query results and variants into Product objects
        final List<Product> products = [];
        for (final jsonMap in productsData) {
          final id = jsonMap['id'] as int;
          
          final catMap = jsonMap['categories'] as Map<String, dynamic>?;
          final catName = catMap?['name'] as String? ?? 'Chưa phân loại';

          products.add(Product(
            id: id,
            name: jsonMap['name'] as String,
            price: (jsonMap['price'] as num).toDouble(),
            categoryId: jsonMap['category_id'] as int? ?? 0,
            categoryName: catName,
            status: jsonMap['status'] as String? ?? 'active',
            imageUrl: jsonMap['image_url'] as String? ?? '',
            description: jsonMap['description'] as String? ?? '',
            material: jsonMap['material'] as String? ?? '',
            elasticity: jsonMap['elasticity'] as String? ?? 'Co giãn nhẹ',
            variants: variantsMap[id] ?? [],
            createdAt: jsonMap['created_at'] != null ? DateTime.parse(jsonMap['created_at'] as String) : null,
          ));
        }

        return products;
      } else {
        print('Failed to load products: ${response.statusCode} - ${response.body}');
        return [];
      }
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  // Toggle active/hidden status of a product via HTTP REST API
  Future<bool> toggleProductStatus(int productId, String currentStatus) async {
    try {
      final newStatus = (currentStatus == 'active') ? 'hidden' : 'active';
      final url = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/products?id=eq.$productId');
      
      final response = await http.patch(
        url,
        headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
          'Content-Type': 'application/json',
          'Prefer': 'return=minimal',
        },
        body: json.encode({'status': newStatus}),
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      print('Error toggling product status: $e');
      return false;
    }
  }

  // Update complete product details and its variants
  Future<bool> updateProductDetails(Product product, List<ProductVariant> variants) async {
    try {
      // 1. Update general info in products table via PATCH
      final productUrl = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/products?id=eq.${product.id}');
      final productRes = await http.patch(
        productUrl,
        headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name': product.name,
          'price': product.price,
          'category_id': product.categoryId,
          'status': product.status,
          'image_url': product.imageUrl,
          'description': product.description,
          'material': product.material,
        }),
      );

      if (productRes.statusCode != 200 && productRes.statusCode != 204) {
        print('Failed to update product general info: ${productRes.statusCode} - ${productRes.body}');
        return false;
      }

      // 2. Delete existing variants in product_variants table for this product
      final deleteVariantsUrl = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/product_variants?product_id=eq.${product.id}');
      final deleteRes = await http.delete(
        deleteVariantsUrl,
        headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
        },
      );

      if (deleteRes.statusCode != 200 && deleteRes.statusCode != 204) {
        print('Failed to clear old variants: ${deleteRes.statusCode} - ${deleteRes.body}');
        return false;
      }

      // 3. Insert current variants in product_variants table via POST
      if (variants.isNotEmpty) {
        final insertVariantsUrl = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/product_variants');
        final variantsBody = variants.map((v) {
          final map = v.toMap();
          map['product_id'] = product.id; // Inject foreign key
          return map;
        }).toList();

        final insertRes = await http.post(
          insertVariantsUrl,
          headers: {
            'apikey': DbConfig.anonKey,
            'Authorization': 'Bearer ${DbConfig.anonKey}',
            'Content-Type': 'application/json',
          },
          body: json.encode(variantsBody),
        );

        if (insertRes.statusCode != 201 && insertRes.statusCode != 200 && insertRes.statusCode != 204) {
          print('Failed to insert new variants: ${insertRes.statusCode} - ${insertRes.body}');
          return false;
        }
      }

      return true;
    } catch (e) {
      print('Error updating product details: $e');
      return false;
    }
  }

  // Create product with variants via single atomic RPC transaction
  Future<Product?> createProduct({
    required String name,
    required double price,
    required int categoryId,
    required String status,
    required String imageUrl,
    required String description,
    required String material,
    required String elasticity,
    required List<ProductVariant> variants,
  }) async {
    try {
      final url = Uri.parse('${DbConfig.supabaseUrl}/rest/v1/rpc/create_product_with_variants');
      
      final Map<String, dynamic> bodyParams = {
        'p_name': name,
        'p_price': price,
        'p_category_id': categoryId,
        'p_status': status,
        'p_image_url': imageUrl,
        'p_description': description,
        'p_material': material,
        'p_elasticity': elasticity,
        'p_variants': variants.map((v) => v.toMap()).toList(),
      };

      final response = await http.post(
        url,
        headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
          'Content-Type': 'application/json',
        },
        body: json.encode(bodyParams),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> productJson = json.decode(response.body);
        return Product.fromMap(productJson, variants);
      } else {
        print('Failed to create product via RPC: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error in createProduct RPC: $e');
      return null;
    }
  }

  // Upload product image to Supabase Storage bucket 'product-images'
  Future<String?> uploadProductImage(String fileName, List<int> bytes, String mimeType) async {
    try {
      final url = Uri.parse('${DbConfig.supabaseUrl}/storage/v1/object/product-images/$fileName');
      
      final response = await http.post(
        url,
        headers: {
          'apikey': DbConfig.anonKey,
          'Authorization': 'Bearer ${DbConfig.anonKey}',
          'Content-Type': mimeType,
        },
        body: bytes,
      );

      if (response.statusCode == 200) {
        return '${DbConfig.supabaseUrl}/storage/v1/object/public/product-images/$fileName';
      } else {
        print('Failed to upload image to Supabase: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error in uploadProductImage: $e');
      return null;
    }
  }
}
