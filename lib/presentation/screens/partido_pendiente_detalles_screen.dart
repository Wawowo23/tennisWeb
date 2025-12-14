import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/presentation/widgets/custom_text_form_field.dart';
import 'package:tenis_web/presentation/widgets/jugador_card_widget.dart';
import 'package:tenis_web/services/partido_service.dart';

class PartidoPendienteDetallesScreen extends StatefulWidget {
  const PartidoPendienteDetallesScreen({super.key, required this.partido});

  final Partido partido;

  @override
  State<PartidoPendienteDetallesScreen> createState() => _PartidoPendienteDetallesScreenState();
}

class _PartidoPendienteDetallesScreenState extends State<PartidoPendienteDetallesScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String torneo = '';
  String ronda = '';
  Jugador? jugador1Seleccionado;
  Jugador? jugador2Seleccionado;

  Partido get partido => widget.partido;

  bool fallo = false;
  bool exito = false;
  PartidoService partidoService = PartidoService();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text('${partido.torneo} - ${partido.ronda}', style: TextStyle(fontWeight: FontWeight.bold),),
        leading: GestureDetector(
          onTap: () {
            context.pushReplacement('/');
          },
          child: Image(image: AssetImage('assets/images/logo-renis.png')),
        ),
      ),
      backgroundColor: colors.primary,
      body: Center(
        child: FutureBuilder<List<Jugador>>(
          future: partidoService.getJugadores(),
          builder: (context, AsyncSnapshot<List<Jugador>> snapshot) {
            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            final List<Jugador> jugadoresDisponibles = snapshot.data!;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: size.width / 3,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        JugadorCard(jugador: partido.jugador1, ancho: 160, alto: 300),
                        SizedBox(width: 50,),
                        Text('VS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                        SizedBox(width: 50,),
                        JugadorCard(jugador: partido.jugador2, ancho: 160, alto: 300),
                      ],
                    ),
                  ),
                  SizedBox(height: 60,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: Form(
                      key: _formKey,
                      child: Container(
                        width: size.width / 3,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      const SizedBox(height: 30),
                                      const Text(
                                        'Torneo',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      CustomTextFormField(
                                        label: 'Nombre del torneo',
                                        icon: const Icon(Icons.flag),
                                        onChanged: (value) => torneo = value,
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty)
                                            return 'Campo requerido';
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 30),
                                      const Text(
                                        'Ronda',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      CustomTextFormField(
                                        label: 'Tipo de ronda del partido',
                                        icon: const Icon(Icons.timer),
                                        onChanged: (value) => ronda = value,
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty)
                                            return 'Campo requerido';
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                    
                                const SizedBox(width: 50),
                    
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const SizedBox(height: 30),
                                      const Text(
                                        'Jugador 1',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      DropdownButtonFormField<Jugador>(
                                        decoration: const InputDecoration(
                                          labelText: 'Selecciona Jugador 1',
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.all(15),
                                        ),
                                        value: jugador1Seleccionado,
                                        items: jugadoresDisponibles
                                            .map((Jugador jugador) {
                                              return DropdownMenuItem<Jugador>(
                                                value: jugador,
                                                child: Text(jugador.nombre!),
                                              );
                                            })
                                            .toList(),
                                        onChanged: (Jugador? value) {
                                          setState(() {
                                            jugador1Seleccionado = value;
                                          });
                                        },
                                        validator: (value) => value == null
                                            ? 'Selección requerida'
                                            : null,
                                      ),
                    
                                      const SizedBox(height: 30),
                    
                                      const Text(
                                        'Jugador 2',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      DropdownButtonFormField<Jugador>(
                                        decoration: const InputDecoration(
                                          labelText: 'Selecciona Jugador 2',
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.all(15),
                                        ),
                                        value: jugador2Seleccionado,
                                        items: jugadoresDisponibles
                                            .map((Jugador jugador) {
                                              return DropdownMenuItem<Jugador>(
                                                value: jugador,
                                                child: Text(jugador.nombre!),
                                              );
                                            })
                                            .toList(),
                                        onChanged: (Jugador? value) {
                                          setState(() {
                                            jugador2Seleccionado = value;
                                          });
                                        },
                                        validator: (value) => value == null
                                            ? 'Selección requerida'
                                            : null,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                    
                            const SizedBox(height: 70),
                    
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    if (!_formKey.currentState!.validate()) {
                                      setState(() => fallo = true);
                                    }
                                    if (jugador1Seleccionado == null ||
                                        jugador2Seleccionado == null) {
                                      setState(() {
                                        fallo = true;
                                        exito = false;
                                      });
                                      return;
                                    }
                                    if (jugador1Seleccionado == jugador2Seleccionado) {
                                      setState(() {
                                        fallo = true;
                                      });
                                    }
                    
                                    setState(() {
                                      fallo = false;
                                      exito = false;
                                    });
                    
                                    bool resultado = await partidoService.patchPartidoPendiente(torneo,ronda,jugador1Seleccionado,jugador2Seleccionado,partido);
                    
                                    setState(() {
                                      fallo = !resultado;
                                      exito = resultado;
                                      if (resultado) {
                                        torneo = '';
                                        ronda = '';
                                        jugador1Seleccionado = null;
                                        jugador2Seleccionado = null;
                                      }
                                    });
                                  }, 
                                  label: const Text(
                                    'Modificar Partido',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  icon: const Icon(Icons.refresh, size: 20),
                                ),
                                const SizedBox(width: 20),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    context.pushReplacement(
                                      '/splash',
                                      extra: '/partidos_pendientes',
                                    );
                                  },
                                  label: const Text(
                                    'Volver al menú',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.home,
                                    size: 20,
                                  ), 
                                ),
                              ],
                            ),
                    
                            const SizedBox(height: 30),
                    
                            if (fallo)
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.red[400],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: const Text(
                                  'Ha ocurrido un fallo o faltan selecciones',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                    
                            if (exito)
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.green[400],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: const Text(
                                  'Partido modificado con éxito',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}