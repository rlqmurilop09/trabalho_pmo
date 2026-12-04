import "package:flutter/material.dart";
import "package:geocoding/geocoding.dart";
import "package:geolocator/geolocator.dart";
import "package:google_fonts/google_fonts.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "package:projeto_pmo/domain/propriedade.dart";
import "package:projeto_pmo/pages/map_sample.dart";
import 'package:provider/provider.dart';
import 'package:projeto_pmo/provider/favorite_provider.dart';


class ContainerAdocao extends StatefulWidget {
  Propriedade propriedade;
  String imagemApi;


  ContainerAdocao({
    super.key,
    required this.propriedade,
    required this.imagemApi,
  });


  @override
  State<ContainerAdocao> createState() => _ContainerAdocaoState();
}


class _ContainerAdocaoState extends State<ContainerAdocao> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {


        //TODO: OBTER A LOCALIZACAO DO ENDERECO


        // Obter a Latitude e a Longitude a partir de um Endereco
        final Geocoding geocoding = Geocoding();
        List<Location> locations = await geocoding.locationFromAddress(widget.propriedade.endereco);


        // Obter a Latitute e a Longitude da primeira localizacao
        var latitude = locations[0].latitude;
        var longitude = locations[0].longitude;


        LatLng location = LatLng(latitude, longitude);




        //TODO: OBTER A LOCALIZACAO ATUAL DO USUARIO


        // Obter localizacao atual do usuario
        Position myLocationPosition = await getCurrentPosition();
        LatLng myLocation = LatLng(myLocationPosition.latitude, myLocationPosition.longitude);




        //TODO: CALCULAR A DISTANCIA ENTRE OS ENDERECOS


        // Calcular a distancia entre dois pontos
        double distance = Geolocator.distanceBetween(
          myLocation.latitude,
          myLocation.longitude,
          location.latitude,
          location.longitude,
        );


        // Converter p/ km
        double distanceInKm = distance / 1000;


        Set<Marker> markers = {
          Marker(
            markerId: MarkerId('1'),
            position: myLocation,
            infoWindow: InfoWindow(title: 'Você está aqui!'),
          ),
          Marker(
            markerId: MarkerId('2'),
            position: location,
            infoWindow: InfoWindow(
              title: 'Local de Adoção - ${widget.propriedade.nome}',
              snippet: 'Distancia de ${distanceInKm.toStringAsFixed(2)} km',
            ),
          ),
        };




        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return MapSample(location: myLocation, markers: markers,);
            },
          ),
        );
      },
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.all(16),


        decoration: BoxDecoration(
          color: Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(16),


          boxShadow: [
            BoxShadow(
              color: Color(0xFF0FFFF),
              blurRadius: 8,
              offset: Offset(4, 8),
            ),
          ],
        ),


        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,


          children: [
            // IMAGEM DO BANCO DE DADOS
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.propriedade.urlImage,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),


            const SizedBox(height: 4),


            // NOME E ONG
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.propriedade.nome,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),


                Row(
                  children: [
                    Text('ONG: Patinha feliz '),
                    Consumer<FavoriteProvider>(
                      builder: (context, favoriteProvider, child) {
                        bool favorito = favoriteProvider.isFavorite(widget.propriedade);

                        return IconButton(
                          onPressed: () {
                            if (!favorito) {
                              favoriteProvider.addFavorite(widget.propriedade);
                            } else {
                              favoriteProvider.removeFavorite(widget.propriedade);
                            }
                          },
                          icon: Icon(
                            Icons.favorite,
                            size: 25,
                            color: favorito ? Colors.red : Colors.blue,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),


            SizedBox(height: 2),


            // INFORMAÇÕES DO ANIMAL
            Text(widget.propriedade.genero),
            Text(widget.propriedade.idade),
            Text(widget.propriedade.especie),
            Text(widget.propriedade.porte),
            Text(widget.propriedade.raca),


            SizedBox(height: 8),


            // VACINADO E CASTRADO
            pin(
              vacina: widget.propriedade.vacinado,
              castrado: widget.propriedade.castrado,
            ),


            SizedBox(height: 16),


            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 8),
              child: Text(
                'Galeria de cães',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),


            // IMAGEM DA API
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.imagemApi,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }


  pin({required String vacina, required String castrado}) {
    return Row(
      children: [
        Container(
          width: 70,
          height: 25,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(child: Text(vacina, style: TextStyle(fontSize: 13))),
        ),
        Container(
          width: 70,
          height: 25,
          decoration: BoxDecoration(
            color: Colors.lightBlueAccent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(child: Text(castrado, style: TextStyle(fontSize: 13))),
        ),
      ],
    );
  }




  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;


    // Verificar se o GPS está ativo
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }


    // Verficar se permissao de acessar os dados de Localizacao
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Solicitar a permissao de acesso aos dados de Localizacao
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }


    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }


    // Retornar a posicao atual do usuario
    return await Geolocator.getCurrentPosition();
  }


}
