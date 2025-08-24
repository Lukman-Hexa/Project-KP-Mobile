import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/laporan.dart';

class ApiService {
  final String baseUrl = "http://127.0.0.1:8000/api";

  Future<Map<String, dynamic>> fetchHomepageData() async {
    final response = await http.get(Uri.parse('$baseUrl/public-homepage'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load homepage data');
    }
  }

  Future<List<Laporan>> fetchPublicLaporans({String? searchTerm}) async {
    final Map<String, dynamic> queryParameters = {};
    if (searchTerm != null && searchTerm.isNotEmpty) {
      queryParameters['search'] = searchTerm;
    }

    final uri = Uri.parse('$baseUrl/public-laporan').replace(queryParameters: queryParameters);

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      Iterable jsonResponse = json.decode(response.body);
      return List<Laporan>.from(jsonResponse.map((model) => Laporan.fromJson(model)));
    } else {
      throw Exception('Failed to load public laporans');
    }
  }
}