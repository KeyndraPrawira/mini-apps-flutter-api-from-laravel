import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mini_apps/models/post_model.dart';

class PostService {
  static const String postsUrl = 'http://localhost:8000/api/posts';

  static Future<List<PostModel>> listPosts() async {
  final response = await http.get(Uri.parse(postsUrl));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((item) => PostModel.fromJson(item)).toList();
  } else {
    throw Exception('Gagal Load Data!');
  }
}

}