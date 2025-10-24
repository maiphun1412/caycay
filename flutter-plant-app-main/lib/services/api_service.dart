import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../data/category_model.dart';
import '../data/bottom_menu.dart';
import '../data/plant_model.dart';

class ApiService {
  /// Điện thoại thật ↔ PC cùng Wi-Fi: dùng IP LAN của PC
  /// (nếu chạy emulator Android thì đổi lại thành http://10.0.2.2:3000/api)
  static const String _base = 'http://10.90.114.246:3000/api';

  final http.Client _client = http.Client();

  Future<List<Category>> getCategories() async {
    final url = Uri.parse('$_base/categories');
    final r = await _client.get(url).timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) {
      throw HttpException('GET $url => ${r.statusCode}: ${r.body}');
    }
    final list = (jsonDecode(r.body) as List);
    return list.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<BottomMenu>> getBottomMenu() async {
    final url = Uri.parse('$_base/bottom-menu');
    final r = await _client.get(url).timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) {
      throw HttpException('GET $url => ${r.statusCode}: ${r.body}');
    }
    final list = (jsonDecode(r.body) as List);
    return list.map((e) => BottomMenu.fromJson(e)).toList();
  }

  Future<List<Plants>> getPlants({int categoryId = 0, List<Category>? cachedCats}) async {
    final url = Uri.parse('$_base/plants?categoryId=$categoryId');
    final r = await _client.get(url).timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) {
      throw HttpException('GET $url => ${r.statusCode}: ${r.body}');
    }
    final list = (jsonDecode(r.body) as List);

    final Map<int, String> catMap = {
      for (final c in (cachedCats ?? <Category>[])) c.id: c.name
    };

    return list.map((e) {
      final catId = (e['CategoryId'] as num).toInt();
      final catName = catMap[catId] ?? 'Unknown';
      return Plants.fromJson(e, categoryName: catName);
    }).toList();
  }

  Future<List<Plants>> getPopular({List<Category>? cachedCats}) async {
    final url = Uri.parse('$_base/plants/popular');
    final r = await _client.get(url).timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) {
      throw HttpException('GET $url => ${r.statusCode}: ${r.body}');
    }
    final list = (jsonDecode(r.body) as List);

    final Map<int, String> catMap = {
      for (final c in (cachedCats ?? <Category>[])) c.id: c.name
    };

    return list.map((e) {
      final catId = (e['CategoryId'] as num).toInt();
      final catName = catMap[catId] ?? 'Unknown';
      return Plants.fromJson(e, categoryName: catName);
    }).toList();
  }
}
