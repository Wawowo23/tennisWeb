// To parse this JSON data, do
//
//     final partidoResponse = partidoResponseFromJson(jsonString);

import 'dart:convert';

import 'package:tenis_web/models/partido_model.dart';

PartidoResponse partidoResponseFromJson(String str) => PartidoResponse.fromJson(json.decode(str));

String partidoResponseToJson(PartidoResponse data) => json.encode(data.toJson());

class PartidoResponse {
    String status;
    List<Partido> data;

    PartidoResponse({
        required this.status,
        required this.data,
    });

    factory PartidoResponse.fromJson(Map<String, dynamic> json) => PartidoResponse(
        status: json["status"],
        data: List<Partido>.from(json["data"].map((x) => Partido.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}



