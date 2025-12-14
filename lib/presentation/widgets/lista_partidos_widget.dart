import 'package:flutter/material.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/widgets/tile_partido_widget.dart';

class ListaPartidosWidget extends StatelessWidget {
  const ListaPartidosWidget({
    super.key,
    required this.size,
    required this.link,
    required this.mensaje,
    required this.partidos,
  });

  final Size size;
  final String mensaje;
  final String link;
  final List<Partido> partidos;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width / 2 + 250,
      
      child: ListView.builder(
        itemCount: partidos.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              SizedBox(height: 40,),
              TilePartido(partido: partidos[index], mensaje: mensaje,link: link,),
            ],
          );
        }, 
        ),
    );
  }
}