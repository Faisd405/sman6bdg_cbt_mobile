import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'exam.dart';

class Exams with ChangeNotifier {
  String? token;
  List<Exam> _data = [];

  Exams(this.token, this._data);

  List<Exam> get data {
    return [..._data];
  }

  Future<void> fetchExams() async {
    final url = Uri.parse('${dotenv.env['API_URL']}/exams');

    final response = await http.get(
      url,
      headers: {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      },
    );

    final extractedData = jsonDecode(response.body)['data']['data']['data'];

    // print(extractedData);

    final List<Exam> loadedExams = [];

    for (var examData in extractedData) {
      loadedExams.add(Exam.fromJson(examData));
    }

    _data = loadedExams;

    notifyListeners();
  }
}
