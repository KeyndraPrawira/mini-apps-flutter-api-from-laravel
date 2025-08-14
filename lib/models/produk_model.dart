// To parse this JSON data, do
//
//     final produkModel = produkModelFromJson(jsonString);

import 'dart:convert';

ProdukModel produkModelFromJson(String str) => ProdukModel.fromJson(json.decode(str));

String produkModelToJson(ProdukModel data) => json.encode(data.toJson());

class ProdukModel {
    List<DataProduk>? data;
    String? message;
    bool? success;

    ProdukModel({
        this.data,
        this.message,
        this.success,
    });

    factory ProdukModel.fromJson(Map<String, dynamic> json) => ProdukModel(
        data: json["data"] == null ? [] : List<DataProduk>.from(json["data"]!.map((x) => DataProduk.fromJson(x))),
        message: json["message"],
        success: json["success"],
    );

    Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
        "success": success,
    };
}

class DataProduk {
    int? id;
    int? idKios;
    String? nama;
    int? idKategori;
    int? harga;
    int? stok;
    String? deskripsi;
    String? gambar;
    DateTime? createdAt;
    DateTime? updatedAt;

    DataProduk({
        this.id,
        this.idKios,
        this.nama,
        this.idKategori,
        this.harga,
        this.stok,
        this.deskripsi,
        this.gambar,
        this.createdAt,
        this.updatedAt,
    });

    factory DataProduk.fromJson(Map<String, dynamic> json) => DataProduk(
        id: json["id"],
        idKios: json["id_kios"],
        nama: json["nama"],
        idKategori: json["id_kategori"],
        harga: json["harga"],
        stok: json["stok"],
        deskripsi: json["deskripsi"],
        gambar: json["gambar"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "id_kios": idKios,
        "nama": nama,
        "id_kategori": idKategori,
        "harga": harga,
        "stok": stok,
        "deskripsi": deskripsi,
        "gambar": gambar,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
