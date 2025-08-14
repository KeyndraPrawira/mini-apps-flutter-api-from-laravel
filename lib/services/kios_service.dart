import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mini_apps/models/kios_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KiosService {
  Future<KiosModel> listKios() async {
  final String baseUrl = 'http://localhost:8000/api';
  
   Future<String?> getToken() async {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('token');
  }

  final token = await getToken();
  final response = await http.get(
    Uri.parse('$baseUrl/kios'), // pastikan sesuai endpoint API
    headers: {
      HttpHeaders.authorizationHeader: 'Bearer $token',
      'Accept': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return KiosModel.fromJson(data); // parse langsung ke model
  } else {
    throw Exception('Gagal memuat kios');
  }
}

}
