import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/widgets/lista_partidos_widget.dart';

class PartidosPendientesScreen extends StatelessWidget {
  const PartidosPendientesScreen({super.key, required this.partidos});

  final List<Partido> partidos;

  @override
  Widget build(BuildContext context) {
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(onPressed: () {
              context.pushReplacement('/inserta_partido');
            }, 
            label: Text('Añadir Partido', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
            icon: Icon(Icons.add, size: 20,),),
            Container(
              height: size.height - 140,
              child: ListaPartidosWidget(size: size, partidos: partidos, link: '/partido_pendiente_detalles', mensaje: 'Ver detalles del partido',))
          ],
        ),
      )
    );
  }
}