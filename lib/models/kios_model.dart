// To parse this JSON data, do
//
//     final kiosModel = kiosModelFromJson(jsonString);

import 'dart:convert';

KiosModel kiosModelFromJson(String str) => KiosModel.fromJson(json.decode(str));

String kiosModelToJson(KiosModel data) => json.encode(data.toJson());

class KiosModel {
    List<DataKios>? data;
    String? message;
    bool? success;

    KiosModel({
        this.data,
        this.message,
        this.success,
    });

    factory KiosModel.fromJson(Map<String, dynamic> json) => KiosModel(
        data: json["data"] == null ? [] : List<DataKios>.from(json["data"]!.map((x) => DataKios.fromJson(x))),
        message: json["message"],
        success: json["success"],
    );

    Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
        "success": success,
    };
}

class DataKios {
    int? id;
    String? nama;
    String? gambarkios;
    String? deskripsi;
    DateTime? createdAt;
    DateTime? updatedAt;

    DataKios({
        this.id,
        this.nama,
        this.gambarkios,
        this.deskripsi,
        this.createdAt,
        this.updatedAt,
    });

    factory DataKios.fromJson(Map<String, dynamic> json) => DataKios(
        id: json["id"],
        nama: json["nama"],
        gambarkios: json["gambarkios"],
        deskripsi: json["deskripsi"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nama": nama,
        "gambarkios": gambarkios,
        "deskripsi": deskripsi,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
