
import 'package:flutter/material.dart';
import 'package:projeto_pmo/provider/favorite_provider.dart';
import 'package:projeto_pmo/widget/container_adocao.dart';
import 'package:provider/provider.dart';

class Favoritos extends StatelessWidget {
  const Favoritos({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritos = context.watch<FavoriteProvider>().favoritos;

    return Scaffold(
      backgroundColor: const Color(0xFFBBDEFB),

      appBar: AppBar(
        title: const Text(
          'Meus Favoritos',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF8FB9E3),
        centerTitle: true,
      ),

      body: favoritos.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: Color(0xFF4F79E3),
            ),

            SizedBox(height: 16),

            Text(
              'Nenhum favorito ainda!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0B42A8),
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Adicione seus animaizinhos preferidos\nà lista de favoritos.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        itemCount: favoritos.length,
        itemBuilder: (context, i) => ContainerAdocao(
          propriedade: favoritos[i],
          imagemApi: favoritos[i].urlImage,
        ),
      ),
    );
  }
}
