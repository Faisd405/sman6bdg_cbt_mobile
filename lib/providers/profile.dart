import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ProfileData {
  int id;
  String email;
  String username;
  String name;
  String images;
  String phone;
  String address;
  String postalCode;
  String province;
  String regency;
  String district;
  String village;

  ProfileData({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
    required this.images,
    required this.phone,
    required this.address,
    required this.postalCode,
    required this.province,
    required this.regency,
    required this.district,
    required this.village,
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

      _data = ProfileData(
        id: responseData['data']['user']['id'],
        email: responseData['data']['user']['email'],
        username: responseData['data']['user']['username'],
        name: responseData['data']['user']['profile']['name'],
        images: responseData['data']['user']['profile']['images'] ??
            'assets/images/avatar.png',
        phone: responseData['data']['user']['profile']['phone'] ??
            'Nomor telepon belum diisi',
        address: responseData['data']['user']['profile']['address'] ??
            'Alamat belum diisi',
        postalCode: responseData['data']['user']['profile']['postal_code'] ??
            'Kode pos belum diisi',
        province: responseData['data']['user']['profile']['province_id'] ??
            'Provinsi belum diisi',
        regency: responseData['data']['user']['profile']['regency_id'] ??
            'Kota atau Kabupaten belum diisi',
        district: responseData['data']['user']['profile']['district_id'] ??
            'Kecamatan belum diisi',
        village: responseData['data']['user']['profile']['village_id'] ??
            'Kelurahan atau desa belum diisi',
      );

      notifyListeners();
    } catch (e) {
      rethrow;
    }
  }
}
