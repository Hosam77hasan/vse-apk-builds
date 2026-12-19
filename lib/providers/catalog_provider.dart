import 'package:flutter/foundation.dart' hide Category;
import '../models/category.dart';
import '../models/product.dart';
import '../services/catalog_service.dart';

class CatalogProvider extends ChangeNotifier {
  final CatalogService _service = CatalogService();

  List<Category> _categories = [];
  List<Product> _products = [];
  String _selectedCategoryId = 'all';
  String _query = '';
  bool _loading = true;
  String? _error;

  List<Category> get categories => _categories;
  List<Product> get products => _products;
  String get selectedCategoryId => _selectedCategoryId;
  String get query => _query;
  bool get loading => _loading;
  String? get error => _error;

  List<Product> get filteredProducts {
    return _products.where((p) {
      final matchesCategory =
          _selectedCategoryId == 'all' || p.categoryId == _selectedCategoryId;
      final matchesQuery = _query.isEmpty ||
          p.name.contains(_query) ||
          p.description.contains(_query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _service.fetchCategories(),
        _service.fetchProducts(),
      ]);
      _categories = results[0] as List<Category>;
      _products = results[1] as List<Product>;
    } catch (e) {
      _error = 'تعذر تحميل المنتجات، حاول مرة أخرى';
    }
    _loading = false;
    notifyListeners();
  }

  void selectCategory(String id) {
    _selectedCategoryId = id;
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value.trim();
    notifyListeners();
  }

  Product? findById(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }
}
