import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:icons_plus/icons_plus.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: Container(
          width: size.width / 2 + 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Bienvenido a la Web de Administración de "Simulador de Tenis 2025"',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.grey[900]
              ),
              textAlign: TextAlign.center,
              ),
              SizedBox(height: 100,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pushReplacement('/splash', extra: '/partidos_pendientes');
                    },
                    child: Container(
                      height: size.width / 8,
                      width: size.width / 8,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.timer, color: Colors.black, size: 70,),
                          SizedBox(height: 10,),
                          Container(
                            height: 100,
                            child: Text('Partidos Pendientes',
                            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black), 
                            textAlign: TextAlign.center,),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pushReplacement('/splash', extra: '/jugadores');
                    },
                    child: Container(
                      height: size.width / 8,
                      width: size.width / 8,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.person, color: Colors.black, size: 70,),
                          SizedBox(height: 10,),
                          Container(
                            height: 100,
                            child: Text('Registro Jugadores',style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center,))
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.pushReplacement('/splash', extra: '/partidos_terminados');
                    },
                    child: Container(
                      height: size.width / 8,
                      width: size.width / 8,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.timer_off_rounded, color: Colors.black, size: 70,),
                          SizedBox(height: 10,),
                          Container(
                            height: 100,
                            child: Text('Partidos Terminados',style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black), textAlign: TextAlign.center,))
                        ],
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}