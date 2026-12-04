import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:projeto_pmo/domain/pet_adocao.dart';

class DetailPage extends StatefulWidget {
  PetAdocao pet;
  LatLng location;
  Set<Marker> markers;

  DetailPage({super.key, required this.pet, required this.location, required this.markers});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  PetAdocao get pet => widget.pet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Stack(
            children: [
              Container(
                height: 400,
                child: GoogleMap(
                  mapType: MapType.normal,
                  markers: widget.markers,
                  initialCameraPosition: CameraPosition(target: widget.location, zoom: 10),
                ),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 32),
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Column(
            children: [
              Text(
                pet.nome,
                style: GoogleFonts.inter(fontSize: 23, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 8),
              Text(
                pet.especie,
                style: GoogleFonts.inter(fontSize: 14, color: Colors.black54),
              ),
              Text(
                pet.cidade,
                style: GoogleFonts.inter(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
