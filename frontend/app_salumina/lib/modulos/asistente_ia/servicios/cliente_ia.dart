import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class ClienteIA {
  final String baseUrl; // Ej: http://localhost:8080/api
  ClienteIA(this.baseUrl);

  Future<String> chat(String mensaje) async {
    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    final r = await http.post(
      Uri.parse('$baseUrl/ia/chat'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'mensaje': mensaje, 'top_k': 5}),
    );
    if (r.statusCode != 200) {
      throw Exception('Error IA: ${r.statusCode} ${r.body}');
    }
    final data = jsonDecode(r.body) as Map<String, dynamic>;
    return data['respuesta'] as String;
  }
}
