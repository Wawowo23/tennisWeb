import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/widgets/lista_partidos_widget.dart';

class PartidosTerminadosScreen extends StatelessWidget {
  const PartidosTerminadosScreen({super.key, required  this.partidos});

  final List<Partido> partidos;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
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
      ),
      body: Center(
        child: ListaPartidosWidget(size: size, partidos: partidos, link: '/partido_resultados', mensaje: 'Pulse para ver el resultado del partido',),
      ),
    );
  }
}



