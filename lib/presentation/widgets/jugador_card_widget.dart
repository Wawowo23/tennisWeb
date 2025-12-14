import 'package:flutter/material.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/presentation/widgets/imagen_jugador_error_widget.dart';

class JugadorCard extends StatelessWidget {
  const JugadorCard({
    super.key,
    required this.jugador,
    required this.ancho,
    required this.alto,
  });

  final Jugador jugador;
  final double ancho;
  final double alto;


  @override
  Widget build(BuildContext context) {
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(jugador.nombre!, 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
            SizedBox(height: 5,),
            Container(
              width: ancho,
              height: alto,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20)
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(20),
                child: ImagenJugadorErrorWidget(url: jugador.urlImagen)
                )
            ),
          ],
        ),
      ),
    );
  }
}