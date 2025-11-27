import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "https://restaurant-api.dicoding.dev";

  static Future<List> getRestaurants() async {
    final res = await http.get(Uri.parse("$baseUrl/list"));
    final data = jsonDecode(res.body);
    return data["restaurants"];
  }

  static Future<Map<String, dynamic>> getDetail(String id) async {
    final res = await http.get(Uri.parse("$baseUrl/detail/$id"));
    final data = jsonDecode(res.body);
    return data["restaurant"];
  }
}
