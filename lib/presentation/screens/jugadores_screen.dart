import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';

class JugadoresScreen extends StatelessWidget {
  const JugadoresScreen({super.key, required this.jugadores});

  final List<Jugador> jugadores;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(onPressed: () {
              context.pushReplacement('/inserta_jugador');
            }, 
            label: Text('Añadir Jugador', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
            icon: Icon(Icons.add, size: 20,),),
            Container(
              width: size.width / 3,
              height: size.height - 140,
              child: ListView.builder(
                itemCount: jugadores.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      SizedBox(height: 15,),
                      GestureDetector(
                      onTap: () {
                        print('hola');
                        context.pushReplacement('/detalle_jugador', extra: jugadores[index]);
                      },
                      child: Container(
                        width: size.width / 3,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius: BorderRadius.circular(20)
                        ),
                        padding: EdgeInsets.all(20),
                        child: Text(jugadores[index].nombre!,
                         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),),
                         )
                         ),
                    ],
                  );
                } 
                )
            )
          ],
        ),
      )
    );
  }
}