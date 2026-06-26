import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../services/database_service.dart';

class AppState extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  // Active Role: 'customer' or 'admin'
  String _currentRole = 'customer';
  String get currentRole => _currentRole;

  // Categories list
  List<Category> _categories = [];
  List<Category> get categories => _categories;
  bool _isLoadingCategories = false;
  bool get isLoadingCategories => _isLoadingCategories;

  // Customer states
  List<Product> _customerProducts = [];
  List<Product> get customerProducts => _customerProducts;
  int? _selectedCategoryCustomer; // Filter by category on customer home page
  int? get selectedCategoryCustomer => _selectedCategoryCustomer;
  bool _isLoadingCustomer = false;
  bool get isLoadingCustomer => _isLoadingCustomer;

  // Admin states
  List<Product> _adminProducts = [];
  List<Product> get adminProducts => _adminProducts;
  int? _selectedCategoryAdmin; // Category filter
  int? get selectedCategoryAdmin => _selectedCategoryAdmin;
  String _selectedStatusAdmin = 'all'; // 'all', 'active', 'hidden'
  String get selectedStatusAdmin => _selectedStatusAdmin;
  String _searchQueryAdmin = ''; // Search input
  String get searchQueryAdmin => _searchQueryAdmin;
  bool _isLoadingAdmin = false;
  bool get isLoadingAdmin => _isLoadingAdmin;

  // Switch roles
  void setRole(String role) {
    if (role != _currentRole) {
      _currentRole = role;
      notifyListeners();
    }
  }

  // Load categories from database (run once on start)
  Future<void> loadCategories() async {
    _isLoadingCategories = true;
    notifyListeners();

    _categories = await _dbService.fetchCategories();

    _isLoadingCategories = false;
    notifyListeners();
  }

  // Load products for the Customer View (only 'active' status products)
  Future<void> loadCustomerProducts() async {
    _isLoadingCustomer = true;
    notifyListeners();

    _customerProducts = await _dbService.fetchProducts(
      categoryId: _selectedCategoryCustomer,
      status: 'active',
    );

    _isLoadingCustomer = false;
    notifyListeners();
  }

  // Load products for the Admin View (all products with filters and search)
  Future<void> loadAdminProducts() async {
    _isLoadingAdmin = true;
    notifyListeners();

    _adminProducts = await _dbService.fetchProducts(
      search: _searchQueryAdmin,
      categoryId: _selectedCategoryAdmin,
      status: _selectedStatusAdmin,
    );

    _isLoadingAdmin = false;
    notifyListeners();
  }

  // Update Customer Category filter
  void setCategoryCustomer(int? categoryId) {
    _selectedCategoryCustomer = categoryId;
    loadCustomerProducts();
  }

  // Update Admin filters
  void setCategoryAdmin(int? categoryId) {
    _selectedCategoryAdmin = categoryId;
    loadAdminProducts();
  }

  void setStatusAdmin(String status) {
    _selectedStatusAdmin = status;
    loadAdminProducts();
  }

  void setSearchQueryAdmin(String query) {
    _searchQueryAdmin = query;
    loadAdminProducts();
  }

  // Toggle Product Status (active/hidden)
  Future<bool> toggleProductStatus(int productId, String currentStatus) async {
    final success = await _dbService.toggleProductStatus(productId, currentStatus);
    if (success) {
      // Reload both screens to ensure data is updated
      await loadAdminProducts();
      await loadCustomerProducts();
      return true;
    }
    return false;
  }

  // Save full product details and sizes
  Future<bool> saveProductDetails(Product product, List<ProductVariant> variants) async {
    final success = await _dbService.updateProductDetails(product, variants);
    if (success) {
      await loadAdminProducts();
      await loadCustomerProducts();
      return true;
    }
    return false;
  }

  // Create product with variants using local Optimistic UI update
  Future<bool> createProductDetails({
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
    final newProductRaw = await _dbService.createProduct(
      name: name,
      price: price,
      categoryId: categoryId,
      status: status,
      imageUrl: imageUrl,
      description: description,
      material: material,
      elasticity: elasticity,
      variants: variants,
    );

    if (newProductRaw != null) {
      // Find the category name from locally loaded categories
      final cat = _categories.firstWhere(
        (c) => c.id == categoryId,
        orElse: () => Category(id: categoryId, name: 'Chưa phân loại', slug: ''),
      );

      // Create a complete product with the category name
      final newProduct = Product(
        id: newProductRaw.id,
        name: newProductRaw.name,
        price: newProductRaw.price,
        categoryId: newProductRaw.categoryId,
        categoryName: cat.name,
        status: newProductRaw.status,
        imageUrl: newProductRaw.imageUrl,
        description: newProductRaw.description,
        material: newProductRaw.material,
        elasticity: newProductRaw.elasticity,
        variants: newProductRaw.variants,
        createdAt: newProductRaw.createdAt,
      );

      // Optimistic UI updates - insert at the beginning of the list
      _adminProducts.insert(0, newProduct);
      
      if (newProduct.status == 'active') {
        _customerProducts.insert(0, newProduct);
      }

      notifyListeners();
      return true;
    }
    return false;
  }

  // Upload image to Supabase storage via DB service
  Future<String?> uploadProductImage(String fileName, List<int> bytes, String mimeType) async {
    return await _dbService.uploadProductImage(fileName, bytes, mimeType);
  }

  @override
  void dispose() {
    _dbService.closeConnection();
    super.dispose();
  }
}
