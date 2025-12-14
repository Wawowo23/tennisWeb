import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/presentation/widgets/custom_text_form_field.dart';
import 'package:tenis_web/services/partido_service.dart';

class InsertaJugadorScreen extends StatefulWidget {
  const InsertaJugadorScreen({super.key});

  @override
  State<InsertaJugadorScreen> createState() => _InsertaJugadorScreenState();
}

class _InsertaJugadorScreenState extends State<InsertaJugadorScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String nombre = '';
  String url = '';
  bool fallo = false;
  bool exito = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: Form(
          key: _formKey,
          child: Container(
            width: MediaQuery.of(context).size.width / 3,
            child: Column(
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
                        if (await partidoService.postJugador(nombre,url)) {
                          exito = true;
                        } else fallo = true;
                        setState(() {
                          nombre = '';
                          url = '';
                        });
                      },
                      label: Text(
                        'Añadir Jugador',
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
                  'Ha ocurrido un fallo',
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
                  'Jugador agregado con éxito',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
                )
                : Container()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
