import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/widgets/jugador_card_widget.dart';
import 'package:tenis_web/utils/utils.dart';

class ResultadosPartidoScreen extends StatelessWidget {
  const ResultadosPartidoScreen({super.key, required this.partido});

  final Partido partido;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            context.pushReplacement('/');
          },
          child: Image(
            image: AssetImage('assets/images/logo-renis.png'),
          ),
        ),
        centerTitle: true,
        title: Text(
          '${partido!.torneo} - ${partido!.ronda}',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      backgroundColor: colors.primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 5, color: Colors.white),
                  ),
                  width: MediaQuery.of(context).size.width / 2 - 30,
                  height: MediaQuery.of(context).size.height - 200,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          partido.jugador1.esGanador()
                          ? Icon(FontAwesome.crown_solid)
                          : Container(),
                          SizedBox(height: 10,),
                          JugadorCard(
                            jugador: partido!.jugador1,
                            alto: 400,
                            ancho: 220,
                          ),
                          
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(width: 5, color: Colors.white),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
          
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: BoxBorder.fromLTRB(
                                  bottom: BorderSide(
                                    width: 2.5,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              child: _HeaderMarcador(),
                            ),
          
                            Container(
                              decoration: BoxDecoration(
                                border: BoxBorder.fromLTRB(
                                  top: BorderSide(width: 2.5, color: Colors.white),
                                ),
                              ),
                              child: Column(
                                children: [
                                  _MarcadorJugador(
                                    jugador: partido!.jugador1,
                                    setActual: partido!.setActual(),
                                  ),
                                  SizedBox(height: 30),
                                  
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 5, color: Colors.white),
                  ),
                  width: MediaQuery.of(context).size.width / 2 - 30,
                  height: MediaQuery.of(context).size.height - 200,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(width: 5, color: Colors.white),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
          
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: BoxBorder.fromLTRB(
                                  bottom: BorderSide(
                                    width: 2.5,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              child: _HeaderMarcador(),
                            ),
          
                            Container(
                              decoration: BoxDecoration(
                                border: BoxBorder.fromLTRB(
                                  top: BorderSide(width: 2.5, color: Colors.white),
                                ),
                              ),
                              child: Column(
                                children: [
                                  _MarcadorJugador(
                                    jugador: partido!.jugador2,
                                    setActual: partido!.setActual(),
                                  ),
                                  SizedBox(height: 30),
                                  
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          partido.jugador2.esGanador()
                          ? Icon(FontAwesome.crown_solid)
                          : Container(),
                          SizedBox(height: 10,),
                          JugadorCard(
                            jugador: partido!.jugador2,
                            ancho: 230,
                            alto: 400,
                          ),
                          
                          
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () {
            context.pushReplacement('/splash',extra: '/partidos_terminados');
          }, child: Text('Regresar al menú'))
        ],
      ),
    );
  }
}


class _MarcadorJugador extends StatelessWidget {
  const _MarcadorJugador({
    super.key,
    required this.jugador,
    required this.setActual,
  });

  final Jugador? jugador;
  final int setActual;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 4,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          
          
          Container(
            width: 115,
            decoration: BoxDecoration(color: Colors.black),
            padding: EdgeInsets.all(12),
            child: Text('${jugador!.juegos![0] < 10? 0 + jugador!.juegos![0] : jugador!.juegos![0].toString()} - ' +
            '${jugador!.juegos![1] < 10? 0 + jugador!.juegos![1] : jugador!.juegos![1].toString()} - ' +
            '${jugador!.juegos![2] < 10? 0 + jugador!.juegos![2] : jugador!.juegos![2].toString()}' 
              ,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 10),
          Container(
            width: 115,
            decoration: BoxDecoration(color: Colors.black),
            padding: EdgeInsets.all(12),
            child: Text(
              '0${jugador!.sets}',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderMarcador extends StatelessWidget {
  const _HeaderMarcador({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 4,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          
          Container(
            width: 115,
            decoration: BoxDecoration(color: Colors.black),
            padding: EdgeInsets.all(12),
            child: Text(
              'JUEGOS',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 10),
          Container(
            width: 115,
            decoration: BoxDecoration(color: Colors.black),
            padding: EdgeInsets.all(12),
            child: Text(
              'SETS',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
