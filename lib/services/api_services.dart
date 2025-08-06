import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = 'http://103.160.63.165/api';

  static Future<bool> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');
    final response = await http.post(url, body: {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['success'] == true;
    }

    return false;
  }

  static Future<bool> register(String email, String password) async {
    final url = Uri.parse('$baseUrl/register');
    final response = await http.post(url, body: {
      'email': email,
      'password': password,
    });

    return response.statusCode == 200;
  }

  static Future<List<dynamic>> fetchEvents() async {
    final url = Uri.parse('$baseUrl/event');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['events'];
    }

    return [];
  }

  static Future<bool> addEvent(String name, String date, String location) async {
    final url = Uri.parse('$baseUrl/event');
    final response = await http.post(url, body: {
      'name': name,
      'date': date,
      'location': location,
    });

    return response.statusCode == 201;
  }
}
