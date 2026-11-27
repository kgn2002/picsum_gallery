import 'package:flutter/foundation.dart';

import '../models/photo.dart';
import '../services/photo_service.dart';

class PhotoProvider extends ChangeNotifier {
  PhotoProvider(this._service);

  final PhotoService _service;
  static const int _pageSize = 20;

  final List<Photo> _photos = [];
  int _page = 1;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;

  List<Photo> get photos => List.unmodifiable(_photos);
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get error => _error;

  Future<void> loadInitial() async {
    if (_isLoading) return;
    _isLoading = true;
    _error = null;
    _page = 1;
    _hasMore = true;
    notifyListeners();

    try {
      final result = await _service.fetchPhotos(page: 1, limit: _pageSize);
      _photos
        ..clear()
        ..addAll(result);
      _hasMore = result.length == _pageSize;
    } catch (_) {
      _error = 'Could not load images. Check your connection and try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore || _error != null) return;
    _isLoadingMore = true;
    notifyListeners();

    try {
      final result =
          await _service.fetchPhotos(page: _page + 1, limit: _pageSize);
      _page++;
      _photos.addAll(result);
      _hasMore = result.length == _pageSize;
    } catch (_) {
      // Keep existing photos; scrolling again retries.
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => loadInitial();
}
