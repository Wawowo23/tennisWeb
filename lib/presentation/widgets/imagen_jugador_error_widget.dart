import 'package:flutter/material.dart';

class ImagenJugadorErrorWidget extends StatelessWidget {
  final String? url;

  const ImagenJugadorErrorWidget({required this.url});

  @override
  Widget build(BuildContext context) {
    // Definimos un tamaño razonable. 300 es demasiado grande para un móvil en Row.
    // Usamos 100-120 aprox, o dejamos que el contenedor padre decida.
    const double size = 110; 

    return url != null && url!.isNotEmpty
            ? Image.network(
                url!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return  Center(
                    child: Icon(Icons.person_off, color: Colors.grey[900], size: 50,),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return  Center(child: CircularProgressIndicator());
                },
              )
            :  Center(
                child: Icon(Icons.person, color: Colors.grey[900], size: 50,),
              );
  }
}