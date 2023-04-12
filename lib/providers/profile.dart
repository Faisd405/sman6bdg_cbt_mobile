import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ProfileData {
  int id;
  String name;
  String email;
  String username;

  ProfileData({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
  });
}

class Profile with ChangeNotifier {
  String? token;
  ProfileData? _data;

  Profile(this.token, this._data);

  ProfileData? get data {
    return _data;
  }

  Future<void> getProfile([refresh = false]) async {
    if (token == null || data != null) return;

    final url = Uri.parse('${dotenv.env['API_URL']}/auth/me');

    try {
      final response = await http.get(
        url,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
        },
      );

      final responseData = jsonDecode(response.body);

      if (responseData['success'] == false && response.statusCode != 200) {
        throw HttpException(responseData['message']);
      }

      final data = responseData['data'];

      _data = ProfileData(
        id: data['id'],
        name: data['name'],
        email: data['email'],
        username: data['username'],
      );
    } catch (e) {
      rethrow;
    }
  }
}
