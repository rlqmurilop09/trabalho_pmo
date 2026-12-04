import 'package:flutter/material.dart';
import 'package:projeto_pmo/domain/propriedade.dart';

class FavoriteProvider extends ChangeNotifier{
  List<Propriedade> _favoritos = [];

  List<Propriedade> get favoritos => _favoritos;

  addFavorite(Propriedade propriedade) {
    _favoritos.add(propriedade);
    notifyListeners();
  }
  removeFavorite(Propriedade propriedade) {
    _favoritos.removeWhere(
          (fav) => fav.nome == propriedade.nome,
    );

    notifyListeners();
  }
  isFavorite(Propriedade propriedade) {
    for (var fav in _favoritos) {
      if (fav.nome == propriedade.nome) {
        return true;
      }
    }

    return false;
  }
}