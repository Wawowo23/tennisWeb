import 'dart:convert';

import 'package:http/http.dart';
import 'package:tenis_web/models/jugador_model.dart';
import 'package:tenis_web/models/partido_model.dart';
import 'package:tenis_web/models/partido_response_model.dart';

class PartidoService {
  final String _url = 'https://backendtennis.onrender.com/api/v1/tenis/';

  Future<List<Partido>> getPartidosPendientes() async {
    List<Partido> partidosPendientes = [];
    Uri uri = Uri.parse('${_url}partidos_pendientes/');
    Response response = await get(uri);

    if (response.statusCode != 200) return partidosPendientes;
    PartidoResponse partidoResponse = partidoResponseFromJson(response.body);
    partidosPendientes = partidoResponse.data;

    for (var partido in partidosPendientes) {
      Map<String, dynamic> mapaJugador1 = await getJugadorById(
        partido.jugador1.id,
      );

      print(partido.jugador1);

      partido.jugador1.nombre = mapaJugador1['nombre'];
      partido.jugador1.urlImagen = mapaJugador1['foto'];

      print(partido.jugador1);
      Map<String, dynamic> mapaJugador2 = await getJugadorById(
        partido.jugador2.id,
      );

      partido.jugador2.nombre = mapaJugador2['nombre'];
      partido.jugador2.urlImagen = mapaJugador2['foto'];
    }

    return partidosPendientes;
  }

  Future<List<Partido>> getPartidosTerminados() async {
    List<Partido> partidosTerminados = [];
    Uri uri = Uri.parse('${_url}partidos_terminados/');
    Response response = await get(uri);

    if (response.statusCode != 200) return partidosTerminados;
    PartidoResponse partidoResponse = partidoResponseFromJson(response.body);
    partidosTerminados = partidoResponse.data;

    for (var partido in partidosTerminados) {
      Map<String, dynamic> mapaJugador1 = await getJugadorById(
        partido.jugador1.id,
      );

      print(partido.jugador1);

      partido.jugador1.nombre = mapaJugador1['nombre'];
      partido.jugador1.urlImagen = mapaJugador1['foto'];

      print(partido.jugador1);
      Map<String, dynamic> mapaJugador2 = await getJugadorById(
        partido.jugador2.id,
      );

      partido.jugador2.nombre = mapaJugador2['nombre'];
      partido.jugador2.urlImagen = mapaJugador2['foto'];
    }

    return partidosTerminados;
  }

  Future<List<Jugador>> getJugadores() async {
    List<Jugador> jugadores = [];
    Uri uri = Uri.parse('${_url}jugadores/');
    Response response = await get(uri);

    if (response.statusCode != 200) return jugadores;
    Map<String, dynamic> jugadoresResponse = jsonDecode(response.body);

    List<dynamic> listaJSON = jugadoresResponse['data'];
    listaJSON.forEach((jugador) {
      print(jugador);
      jugadores.add(Jugador.fromJsonListaJugadores(jugador));
    });

    print(jugadores);

    return jugadores;
  }

  Future<Map<String, dynamic>> getJugadorById(String id) async {
    print('Entra al jugador');
    Map<String, dynamic> mapaJugador = {};
    Uri uri = Uri.parse('${_url}jugadores/${id}');
    Response response = await get(uri);

    print('Hace el get');
    if (response.statusCode != 200) return mapaJugador;

    print('pasa el if');

    print(mapaJugador);
    mapaJugador = jsonDecode(response.body);
    return mapaJugador['data'];
  }

  Future<bool> guardaPartidoTerminado(Partido partido) async {
    Uri uri = Uri.parse('${_url}partidos_terminados/');

    print(partido.toJson());
    Response response = await post(
      uri,
      body: jsonEncode(partido.toJson()),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );

    if (response.statusCode != 201) return false;

    return true;
  }

  Future<bool> deletePartido(String id) async {
    Uri uri = Uri.parse('${_url}partidos_pendientes/$id');
    Response response = await delete(uri);

    if (response.statusCode != 204) return false;

    return true;
  }

  Future<bool> postJugador(String nombre, String url) async {
    print(nombre);
    print(url);
    Uri uri = Uri.parse('${_url}jugadores/');
    Map<String, String> mapaJugador = {'nombre': nombre, 'foto': url};
    print(mapaJugador);
    print(jsonEncode(mapaJugador));
    Response response = await post(
      uri,
      body: jsonEncode(mapaJugador),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    print(response.statusCode);
    if (response.statusCode != 201) return false;
    return true;
  }

  Future<bool> actualizaJugador(String nombre,String url,Jugador jugador,) async {
    Uri uri = Uri.parse('${_url}jugadores/${jugador.id}');
    if (nombre == '' && url == '') return false;
    Map<String, String> mapaJugador = {
      'nombre': (nombre == '' ? jugador.nombre : nombre)!,
      'foto': (url == '' ? jugador.urlImagen : url)!,
    };
    print(mapaJugador);
    print(jsonEncode(mapaJugador));
    Response response = await patch(
      uri,
      body: jsonEncode(mapaJugador),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    if (response.statusCode != 200) return false;

    return true;
  }

  Future<bool> postPartidoPendiente(String torneo, String ronda, Jugador? jugador1seleccionado, Jugador? jugador2seleccionado) async {
    Uri uri = Uri.parse('${_url}partidos_pendientes');
    Map<String, dynamic> mapaPartido = {
      'torneo': torneo,
      'ronda': ronda,
      'jugador1': {
        'id': jugador1seleccionado!.id,
        'juegos': [0,0,0],
        'sets': 0
      },
      'jugador2': {
        'id': jugador2seleccionado!.id,
        'juegos': [0,0,0],
        'sets': 0
      },
      'saque': true
    };
    print(mapaPartido);
    
    Response response = await post(
      uri,
      body: jsonEncode(mapaPartido),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    if (response.statusCode != 201) return false;

    return true;
  }

  Future<bool> patchPartidoPendiente(String torneo, String ronda, Jugador? jugador1seleccionado, Jugador? jugador2seleccionado, Partido partido) async {
    Uri uri = Uri.parse('${_url}partidos_pendientes/${partido.id}');
    Map<String, dynamic> mapaPartido = {
      'torneo': torneo,
      'ronda': ronda,
      'jugador1': {
        'id': jugador1seleccionado!.id,
        'juegos': [0,0,0],
        'sets': 0
      },
      'jugador2': {
        'id': jugador2seleccionado!.id,
        'juegos': [0,0,0],
        'sets': 0
      },
      'saque': true
    };
    print(mapaPartido);
    
    Response response = await patch(
      uri,
      body: jsonEncode(mapaPartido),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    if (response.statusCode != 200) return false;

    return true;
  }
}
