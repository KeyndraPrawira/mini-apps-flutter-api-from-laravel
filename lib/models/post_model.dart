// To parse this JSON data, do
//
//     final postModel = postModelFromJson(jsonString);

import 'dart:convert';

PostModel postModelFromJson(String str) => PostModel.fromJson(json.decode(str));

String postModelToJson(PostModel data) => json.encode(data.toJson());

class PostModel {
  bool? success;
  List<Data>? data;
  String? message;

  PostModel({
    this.success,
    this.data,
    this.message,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.map((x) => x.toJson()).toList(),
        "message": message,
      };
}


class Data {
    String? title;
    String? slug;
    String? content;
    String? status;
    String? photo;
    DateTime? updatedAt;
    DateTime? createdAt;
    int? id;

    Data({
        this.title,
        this.slug,
        this.content,
        this.status,
        this.photo,
        this.updatedAt,
        this.createdAt,
        this.id,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        title: json["title"],
        slug: json["slug"],
        content: json["content"],
        status: json["status"],
        photo: json["photo"],
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "slug": slug,
        "content": content,
        "status": status,
        "photo": photo,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
    };
}
