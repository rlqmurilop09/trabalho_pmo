import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_pmo/homepage.dart';
import 'package:projeto_pmo/provider/favorito_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavoriteProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    ),
  );
}
