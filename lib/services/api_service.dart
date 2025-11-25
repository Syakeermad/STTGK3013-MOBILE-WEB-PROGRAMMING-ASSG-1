import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://localhost/pawpal_backend/";

  Future<Map<String, dynamic>> registerUser(
      String name, String email, String password, String phone) async {
    final url = Uri.parse("${baseUrl}register_user.php");
    final response = await http.post(url, body: {
      "name": name,
      "email": email,
      "password": password,
      "phone": phone,
    });
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> loginUser(String email, String password) async {
    final url = Uri.parse("${baseUrl}login_user.php");
    final response = await http.post(url, body: {
      "email": email,
      "password": password,
    });
    return json.decode(response.body);
  }
}
