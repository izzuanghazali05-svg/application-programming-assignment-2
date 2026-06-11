import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/homestay.dart';

class HomestayService {
  static const String _proxy = 'https://corsproxy.io/?url=';
  static const String _baseUrl = 'http://slum78.myddns.me/homestay2u/api';

  Future<List<Homestay>> fetchHomestays({String? search, String? state}) async {
    String endpoint = '/homestays?limit=50';
    if (search != null && search.isNotEmpty) {
      endpoint += '&search=${Uri.encodeComponent(search)}';
    }
    if (state != null && state.isNotEmpty) {
      endpoint += '&state=${Uri.encodeComponent(state)}';
    }

    final rawUrl = '$_baseUrl$endpoint';
    final url = kIsWeb ? '$_proxy${Uri.encodeComponent(rawUrl)}' : rawUrl;

    final response = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      final List<dynamic> items = decoded['data'] ?? [];
      return items.map((e) => Homestay.fromJson(e)).toList();
    } else {
      throw Exception('Server error: ${response.statusCode}');
    }
  }
}
