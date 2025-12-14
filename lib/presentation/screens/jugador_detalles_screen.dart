import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/presentation/widgets/custom_text_form_field.dart';
import 'package:tenis_web/presentation/widgets/jugador_card_widget.dart';
import 'package:tenis_web/services/partido_service.dart';

class JugadorDetallesScreen extends StatefulWidget {
  const JugadorDetallesScreen({super.key, required  this.jugador});

  final Jugador jugador;

  @override
  State<JugadorDetallesScreen> createState() => _JugadorDetallesScreenState();
}

class _JugadorDetallesScreenState extends State<JugadorDetallesScreen> {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Jugador get jugador => widget.jugador;
  String nombre = '';
  String url = '';
  bool fallo = false;
  bool exito = false;
  @override
  Widget build(BuildContext context) {
        final colors = Theme.of(context).colorScheme;

    return  Scaffold(
      backgroundColor: colors.primary,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            context.pushReplacement('/');
          },
          child: Image(image: AssetImage('assets/images/logo-renis.png')),
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20)
                ),
                height: MediaQuery.of(context).size.width / 3 - 100,
                width: MediaQuery.of(context).size.width / 3 ,
                padding: EdgeInsets.all(15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 30),
                    Text(
                      'Nombre',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      
                      label: 'Nombre del jugador',
                      icon: Icon(Icons.person),
                      onChanged: (value) {
                        nombre = value;
                        setState(() {});
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        if (value.trim().isEmpty) return 'Campo requerido';
                        return null;
                      },
                    ),
                    SizedBox(height: 30),
                    Text(
                      'Foto',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    CustomTextFormField(
                      label: 'Url de la foto del jugador',
                      icon: Icon(Icons.photo),
                      onChanged: (value) {
                        url = value;
                        setState(() {});
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        if (value.trim().isEmpty) return 'Campo requerido';
                        return null;
                      },
                    ),
                    SizedBox(height: 70),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async{
                            print(nombre);
                            print(url);
                            exito = false;
                            fallo = false;
                            PartidoService partidoService = PartidoService();
                            if (await partidoService.actualizaJugador(nombre,url,jugador)) {
                              exito = true;
                            } else fallo = true;
                            setState(() {
                              nombre = '';
                              url = '';
                            });
                          },
                          label: Text(
                            'Actualizar Jugador',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          icon: Icon(Icons.add, size: 20),
                        ),
                        SizedBox(width: 20),
                        ElevatedButton.icon(
                          onPressed: () {
                            context.pushReplacement('/splash', extra: '/jugadores');
                          },
                          label: Text(
                            'Volver al menú',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          icon: Icon(Icons.add, size: 20),
                        ),
                      ],
                    ),
              
                    SizedBox(height: 30,),
                    fallo 
                    ? Container(
                      decoration: BoxDecoration(
                        color: Colors.red[400],
                        borderRadius: BorderRadius.circular(10)
                      ),
                      padding: EdgeInsets.all(12),
                      child: Text(
                      'No se ha podido actualizar la información del jugador',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    )
                    : Container(),
              
                    exito 
                    ? Container(
                      decoration: BoxDecoration(
                        color: Colors.green[400],
                        borderRadius: BorderRadius.circular(10)
                      ),
                      padding: EdgeInsets.all(12),
                      child: Text(
                      'Jugador actualizado con éxito',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    )
                    : Container()
                  ],
                ),
              ),
            ),
            SizedBox(width: 60,),
            JugadorCard(jugador: jugador, ancho: 200, alto: 400)
          ],
          
        ),
      ),
    );
  }
}