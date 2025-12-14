import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/partido_model.dart';

class TilePartido extends StatelessWidget {
  const TilePartido({super.key, required  this.partido, required this.mensaje, required this.link});

  final Partido partido;
  final String mensaje;
  final String link;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;    
    return GestureDetector(
      onTap: () {
        context.pushReplacement(link, extra: partido);
      },
      child: Padding(
        padding: EdgeInsets.all(10),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    Text(
                      '${partido.torneo} - ${partido.ronda}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
              
              Container(
                height: 180,
                color: colors.primary,
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 200,
                      height: 100,
                      child: Text(partido.jugador1.nombre!, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white),textAlign: TextAlign.center)),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        
                          Text(
                            'VS',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        
                        SizedBox(height: 10),
                        Text(
                          mensaje,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 100,
                      width: 200,
                      child: Text(partido.jugador2.nombre!, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white),
                      textAlign: TextAlign.center,)),
                    
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

