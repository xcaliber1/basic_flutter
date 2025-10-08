import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:basic/model/pic.dart';

import 'dart:convert';

class Picprovider with ChangeNotifier {
  List<Pic> _data = [];
  bool _isLoading = false;
  String? _error;

  List<Pic> get data => _data;
  bool get isLoading => _isLoading;
  String? get error => _error;



  Future<void> fetchData() async{
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://api.escuelajs.co/api/v1/categories'));
      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        _data = jsonList.map((json) => Pic.fromJson(json)).toList();
      } else {
        _error = 'Failed to load data: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Error fetching data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}