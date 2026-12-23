import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/product.dart';

/// طبقة الاتصال الحقيقية بالخادم (REST API)
/// عند ضبط AppConfig.apiBaseUrl ستجلب البيانات الحقيقية مباشرةً من لوحة التحكم.
class MaqwatiApiService {
  Future<List<Product>> fetchProducts() async {
    if (!AppConfig.isBackendConfigured) return [];
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/products');
    final res = await http.get(uri).timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) return [];
    final List data = jsonDecode(res.body) as List;
    return data.map((j) {
      final map = j as Map<String, dynamic>;
      return Product(
        id: map['id'].toString(),
        name: map['name']?.toString() ?? '',
        category: map['category']?.toString() ?? 'قات قطف اليوم',
        origin: map['origin']?.toString() ?? '',
        price: (map['price'] as num?)?.toDouble() ?? 0,
        badge: map['badge']?.toString(),
        description: map['description']?.toString() ?? '',
        rating: (map['rating'] as num?)?.toDouble() ?? 0,
        reviewsCount: (map['reviews_count'] as num?)?.toInt() ?? 0,
        freshnessLabel: map['freshness_label']?.toString() ?? 'قطف اليوم',
        accentShade: (map['accent_shade'] as num?)?.toInt() ?? 0,
      );
    }).toList();
  }

  Future<bool> submitOrder(Map<String, dynamic> payload) async {
    if (!AppConfig.isBackendConfigured) return false;
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/orders');
    final res = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 15));
    return res.statusCode >= 200 && res.statusCode < 300;
  }

  Future<Map<String, dynamic>?> validateCoupon(String code, double subtotal) async {
    if (!AppConfig.isBackendConfigured) return null;
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/coupons/validate');
    final res = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'code': code, 'subtotal': subtotal}),
        )
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) return null;
    return jsonDecode(res.body) as Map<String, dynamic>;
  }
}
