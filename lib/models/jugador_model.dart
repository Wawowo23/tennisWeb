class Jugador {
    String id;
    String ? nombre;
    String ? urlImagen;
    List<int>? juegos;
    int puntos = 0;
    int? sets;

    Jugador({
        required this.id,
        this.juegos,
        this.sets,
        this.nombre,
        this.urlImagen
    });

    factory Jugador.fromJson(Map<String, dynamic> json) => Jugador(
        id: json["id"],
        juegos: List<int>.from(json["juegos"].map((x) => x)),
        sets: json["sets"],
    );

    factory Jugador.fromJsonListaJugadores(Map<String, dynamic> json) => Jugador(
        id: json["id"],
        nombre: json["nombre"],
        urlImagen: json["foto"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "juegos": List<dynamic>.from(juegos!.map((x) => x)),
        "sets": sets,
    };

    @override
  bool operator ==(Object other) {
    // 1. Comprueba que no es el mismo objeto en memoria
    if (identical(this, other)) return true;
    
    // 2. Comprueba que 'other' es un Jugador y que sus IDs coinciden
    return other is Jugador &&
           other.id != null && // Aseguramos que el ID no sea null para la comparación
           other.id == id;
  }

  @override
  // Genera un código hash único basado en el ID
  int get hashCode => id.hashCode;


    @override
    String toString() {
        return 'Jugador {'
            'id: $id, '
            'nombre: $nombre, '
            'urlImagen: $urlImagen, '
            'juegos: $juegos, '
            'sets: $sets'
            '}';
    }

    

  bool esGanador() {
    return sets == 2;
  }

  
}
