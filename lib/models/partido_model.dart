import 'package:tenis_web/models/jugador_model.dart';

class Partido {
    String id;
    bool saque;
    String torneo;
    String ? ronda;
    Jugador jugador1;
    Jugador jugador2;
    bool tieBreak = false;


    Partido({
        required this.id,
        required this.saque,
        required this.torneo,
         this.ronda,
        required this.jugador1,
        required this.jugador2,
    });

    factory Partido.fromJson(Map<String, dynamic> json) => Partido(
        id: json["id"],
        saque: json["saque"] ?? false,
        torneo: json["torneo"],
        ronda: json["ronda"],
        jugador1: Jugador.fromJson(json["jugador1"]),
        jugador2: Jugador.fromJson(json["jugador2"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "saque": saque,
        "torneo": torneo,
        "ronda": ronda,
        "jugador1": jugador1.toJson(),
        "jugador2": jugador2.toJson(),
    };

    @override
    String toString() {
        return 'Partido {'
            'id: $id, '
            'saque: $saque, '
            'torneo: $torneo, '
            'ronda: $ronda, '
            'jugador1: ${jugador1.toString()}, '
            'jugador2: ${jugador2.toString()}'
            '}';
    }

    int setActual(){
    return jugador1.sets! + jugador2.sets!;
  }

    bool hayGanador() {
    return jugador1.esGanador() || jugador2.esGanador();
  }

  Jugador getGanador() {
    return jugador1.esGanador() ? jugador1 : jugador2;
  }
  
}