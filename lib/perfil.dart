
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projeto_pmo/domain/historia_animal.dart';
import 'package:projeto_pmo/provider/favorito_provider.dart';
import 'package:projeto_pmo/widget/container_historia.dart';
import 'package:provider/provider.dart';

class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    List<HistoriaAnimal> favoritos =
        context.watch<FavoriteProvider>().favoritos;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Página de Perfil',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.grey[300],
                child: const Icon(
                  Icons.person,
                  size: 30,
                ),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fulano da Silva Beltrano',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const Text(
                    'fulano@email.com',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Meu histórico',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildHistoricoItem(Icons.pets, "ONG'S"),
              buildHistoricoItem(Icons.attach_money, 'Doações'),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Meus favoritos',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          if (favoritos.isEmpty)
            const Text(
              'Nenhum animal favoritado ainda.',
              style: TextStyle(color: Colors.grey),
            )
          else
            ...favoritos.map(
                  (historia) => ContainerHistoria(
                historia: historia,
              ),
            ),

          const SizedBox(height: 20),

          const Divider(),

          buildOpcao(Icons.settings, 'Configurações'),
          buildOpcao(Icons.help, 'Contato com desenvolvedores'),
          buildOpcao(Icons.logout, 'Sair do app'),
        ],
      ),
    );
  }

  Widget buildHistoricoItem(IconData icon, String texto) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 40,
            color: Colors.blue,
          ),
        ),

        const SizedBox(height: 5),

        Text(texto),
      ],
    );
  }

  Widget buildOpcao(IconData icon, String texto) {
    return ListTile(
      leading: Icon(icon),
      title: Text(texto),
      onTap: () {},
    );
  }
}
