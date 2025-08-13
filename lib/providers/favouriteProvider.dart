import 'package:flutter/material.dart';
import 'package:letz_go/model/favouriteModel.dart';

class FavoritesProvider with ChangeNotifier {
  List<FavoriteEvent> _favorites = [];

get favorites => _favorites;

  void toggleFavorite(FavoriteEvent event) {
    if (_favorites.any((e) => e.date == event.date)) {
      _favorites.removeWhere((e) => e.date == event.date);
    } else {
      _favorites.add(event);
    }
    notifyListeners();
    print("Favorites count: ${_favorites.length}");
  }

  bool isFavorited(String date) {
    return _favorites.any((e) => e.date == date);
  }
}
