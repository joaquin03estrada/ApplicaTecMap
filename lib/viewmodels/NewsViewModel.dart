
import 'dart:async';

import 'package:flutter/material.dart';

import '../models/NewsModel.dart';
import '../services/NewsServices.dart';

class NewsViewModel extends ChangeNotifier {
  final NewsService _newsServices = NewsService();

  List<NewsModel> newList = [];
  bool isLoading = true;
  String errorMessage = '';

  Timer? _debounce;
  int _requestId = 0;
  bool _disposed = false;

  NewsViewModel() {
    fetchNews();
  }

  Future<void> fetchNews([String query = '']) async {
    final int currentRequestId = ++_requestId;

    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final List<NewsModel> noticias = await _newsServices.getLatestNews(
        query: query.trim(),
      );

      if (_disposed || currentRequestId != _requestId) return;

      newList = noticias;
    } catch (e) {
      if (_disposed || currentRequestId != _requestId) return;

      errorMessage =
          'No se pudieron cargar las noticias. Verifica tu conexión.';

      debugPrint(e.toString());
    } finally {
      if (!_disposed && currentRequestId == _requestId) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  void onSearchQueryChanged(String query) {
    _debounce?.cancel();
    _requestId++;

    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (!_disposed) {
        fetchNews(query);
      }
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _requestId++;
    _debounce?.cancel();
    _newsServices.dispose();
    super.dispose();
  }
}
