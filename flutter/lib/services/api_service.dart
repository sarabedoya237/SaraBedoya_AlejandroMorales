import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';
import '../models/moneda.dart';
import '../models/cambio_moneda.dart';


class ApiService {
  // -----------------------------------------------------------
  // 1. LOGIN
  // -----------------------------------------------------------
  Future<bool> login(String usuario, String clave) async {
    final url = Uri.parse(
        '${ApiConstants.baseUrl}/api/usuarios/validar/$usuario/$clave');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final token = data['token'];
      if (token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        return true;
      }
    }

    return false;
  }

  // -----------------------------------------------------------
  // 2. OBTENER TOKEN GUARDADO
  // -----------------------------------------------------------
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // -----------------------------------------------------------
  // 3. LISTAR MONEDAS
  // -----------------------------------------------------------
  Future<List<Moneda>> listarMonedas() async {
    final token = await getToken();
    if (token == null) return [];

    final url = Uri.parse('${ApiConstants.baseUrl}/api/monedas/listar');

    final response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((m) => Moneda.fromJson(m)).toList();
    }

    return [];
  }

  // -----------------------------------------------------------
  // 4. LISTAR CAMBIOS POR PERIODO
  // -----------------------------------------------------------
  Future<List<CambioMoneda>> listarCambios(
      int idMoneda, String fechaInicio, String fechaFin) async {
    final token = await getToken();
    if (token == null) return [];

    final url =
        Uri.parse('${ApiConstants.baseUrl}/api/monedas/listarporperiodo');

    final body = {
      "idMoneda": idMoneda,
      "fechaInicio": fechaInicio,
      "fechaFin": fechaFin
    };

    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((c) => CambioMoneda.fromJson(c)).toList();
    }

    return [];
  }
}
