import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<News> _items = [];
  List<News> _filteredItems = [];
  bool _isLoading = false;

  List<News> get items => _filteredItems;
  bool get isLoading => _isLoading;

  // LINK API THẬT CỦA BẠN ĐÃ ĐƯỢC CẬP NHẬT
  final String apiUrl = "https://69e0365629c070e6597b3918.mockapi.io/news";

  Future<void> fetchNews() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        // Giải mã JSON trả về thành danh sách
        List<dynamic> data = json.decode(response.body);

        // Chuyển danh sách dữ liệu thành List<News>
        _items = data.map((item) => News.fromJson(item)).toList();
        _filteredItems = _items;
      } else {
        debugPrint("Lỗi Server: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Lỗi kết nối API: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Chức năng tìm kiếm bài báo theo tiêu đề (2.0 điểm)
  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredItems = _items;
    } else {
      _filteredItems = _items
          .where((news) => news.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Chức năng yêu thích (Favorite)
  void toggleFavorite(News news) {
    news.isFavorite = !news.isFavorite;
    notifyListeners();
  }

  // Lấy danh sách các bài đã thích
  List<News> get favoriteItems => _items.where((item) => item.isFavorite).toList();
}