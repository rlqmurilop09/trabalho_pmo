import 'package:geocoding/geocoding.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:projeto_pmo/domain/historia_animal.dart';
import 'package:projeto_pmo/provider/favorito_provider.dart';
import 'package:projeto_pmo/pages/map_page.dart';
import 'package:geocoding_platform_interface/geocoding_platform_interface.dart';

class ContainerHistoria extends StatefulWidget {
  final HistoriaAnimal historia;

  const ContainerHistoria({
    super.key,
    required this.historia,
  });

  @override
  State<ContainerHistoria> createState() =>
      _ContainerHistoriaState();
}

class _ContainerHistoriaState extends State<ContainerHistoria> {

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: abrirMapa,

      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: const Color.fromRGBO(0, 0, 0, 0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),

                  child: Image.network(
                    widget.historia.urlImage,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return buildImagemPadrao();
                    },
                  ),
                ),

                Positioned(
                  top: 8,
                  right: 8,
                  child: buildIconButton(),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    widget.historia.nome,

                    style: GoogleFonts.poppins(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF333333),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    widget.historia.historia,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,

                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      widget.historia.adotado.toLowerCase() == 'sim' ||
                          widget.historia.adotado.toLowerCase() == 'true'
                          ? 'Adotado 💙'
                          : 'Disponível para adoção',

                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF3478A8),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 17,
                        color: Color(0xFF64A5D8),
                      ),

                      const SizedBox(width: 5),

                      Text(
                        widget.historia.cidade.isEmpty
                            ? 'Cidade não informada'
                            : widget.historia.cidade,

                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> abrirMapa() async {
    try {
      if (widget.historia.cidade.trim().isEmpty) {
        throw Exception('Cidade do animal não informada.');
      }

      List<Location> locations =
      await GeocodingPlatform.instance.locationFromAddress(
        '${widget.historia.cidade}, Brasil',
      );

      if (locations.isEmpty) {
        throw Exception('Localização não encontrada.');
      }

      LatLng animalLocation = LatLng(
        locations[0].latitude,
        locations[0].longitude,
      );

      Position myPosition = await _determinePosition();

      LatLng myLocation = LatLng(
        myPosition.latitude,
        myPosition.longitude,
      );

      double distance = Geolocator.distanceBetween(
        myLocation.latitude,
        myLocation.longitude,
        animalLocation.latitude,
        animalLocation.longitude,
      );

      double distanceInKm = distance / 1000;

      Set<Marker> markers = {
        Marker(
          markerId: const MarkerId('usuario'),
          position: myLocation,
          infoWindow: const InfoWindow(
            title: 'Você está aqui!',
          ),
        ),

        Marker(
          markerId: const MarkerId('animal'),
          position: animalLocation,
          infoWindow: InfoWindow(
            title: widget.historia.nome,
            snippet:
            'Distância de ${distanceInKm.toStringAsFixed(2)} km',
          ),
        ),
      };

      if (!mounted) return;

      Navigator.push(
        context,

        MaterialPageRoute(
          builder: (context) {
            return MapPage(
              historia: widget.historia,
              location: animalLocation,
              markers: markers,
            );
          },
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao abrir localização: $e'),
        ),
      );
    }
  }

  IconButton buildIconButton() {
    bool isFavorite = context
        .watch<FavoriteProvider>()
        .isFavorite(widget.historia);

    return IconButton(
      onPressed: () {
        if (isFavorite) {
          context
              .read<FavoriteProvider>()
              .removeFavorite(widget.historia);
        } else {
          context
              .read<FavoriteProvider>()
              .addFavorite(widget.historia);
        }
      },

      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        size: 36,
        color: isFavorite
            ? const Color(0xFFE41D56)
            : Colors.grey,
      ),
    );
  }

  Widget buildImagemPadrao() {
    return Container(
      height: 250,
      width: double.infinity,
      color: const Color(0xFFE3F2FD),

      child: const Center(
        child: Icon(
          Icons.pets,
          size: 70,
          color: Color(0xFF90CAF9),
        ),
      ),
    );
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('O serviço de localização está desligado.');
    }

    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        throw Exception('Permissão de localização negada.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Permissão de localização negada permanentemente.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }
}
