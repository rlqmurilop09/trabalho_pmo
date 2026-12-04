import 'package:flutter/material.dart';
import 'package:projeto_pmo/domain/historia_animal.dart';

class FavoriteProvider extends ChangeNotifier {
  List<HistoriaAnimal> favoritos = [];

  void addFavorite(HistoriaAnimal historia) {
    if (!isFavorite(historia)) {
      favoritos.add(historia);
      notifyListeners();
    }
  }

  void removeFavorite(HistoriaAnimal historia) {
    favoritos.removeWhere((fav) => fav.id == historia.id);
    notifyListeners();
  }

  bool isFavorite(HistoriaAnimal historia) {
    return favoritos.any((fav) => fav.id == historia.id);
  }
}
