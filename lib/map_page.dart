
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:projeto_pmo/domain/historia_animal.dart';

class MapPage extends StatefulWidget {
  final HistoriaAnimal historia;
  final LatLng location;
  final Set<Marker> markers;

  const MapPage({
    super.key,
    required this.historia,
    required this.location,
    required this.markers,
  });

  @override
  State<MapPage> createState() => MapPageState();
}

class MapPageState extends State<MapPage> {
  GoogleMapController? _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Localização de ${widget.historia.nome}',
        ),
        backgroundColor: const Color(0xFF90CAF9),
      ),

      body: GoogleMap(
        mapType: MapType.normal,

        initialCameraPosition: CameraPosition(
          target: widget.location,
          zoom: 13,
        ),

        markers: widget.markers,

        onMapCreated: (GoogleMapController controller) {
          _controller = controller;
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF90CAF9),

        onPressed: () {
          _controller?.animateCamera(
            CameraUpdate.newLatLngZoom(
              widget.location,
              15,
            ),
          );
        },

        child: const Icon(Icons.location_on),
      ),
    );
  }
}
