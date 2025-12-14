
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/services/partido_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.link});

  final String link;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  
  @override
  
  SplashScreen get widget => super.widget;

  String get link => widget.link;

  @override
  void initState() {
    super.initState();
    print(link);
    switch(link) {
      case '/partidos_pendientes':
        _getPartidosPendientes();
      case '/partidos_terminados':
        _getPartidosTerminados();
      case '/jugadores':
        _getJugadores();
    }
  }
   

  _getPartidosPendientes() async {
    PartidoService partidoService = PartidoService();
    List<Partido> partidosPendientes = await partidoService.getPartidosPendientes();
    print('Ha salido del metodo');
    context.pushReplacement('/partidos_pendientes', extra: partidosPendientes);
  }

  _getPartidosTerminados() async {
    PartidoService partidoService = PartidoService();
    List<Partido> partidosTerminados = await partidoService.getPartidosTerminados();
    print('Ha salido del metodo');
    context.pushReplacement('/partidos_terminados', extra: partidosTerminados);
  }

  _getJugadores() async {
    PartidoService partidoService = PartidoService();
    List<Jugador> jugadores = await partidoService.getJugadores();
    print('Ha salido del metodo');
    context.pushReplacement('/jugadores', extra: jugadores);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}