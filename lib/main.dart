import 'package:flutter/material.dart';
import 'package:projeto_pmo/homepage.dart';
import 'package:projeto_pmo/provider/favorite_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // MultiProvider deixa os providers disponíveis para o app todo
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FavoriteProvider())],
      child: MaterialApp(home: HomePage()),
    ),
  );
}