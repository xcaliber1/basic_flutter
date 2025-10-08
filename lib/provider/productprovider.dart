import 'package:basic/model/product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'dart:convert';

class ProductProvider with ChangeNotifier {
  
  List<Products> _prod = [];
  bool _isLoading = false;
  String? _error;
  
  
  List<Products>  get prod => _prod;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  
  Future<void> fetchData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://api.escuelajs.co/api/v1/products'));
      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        _prod = jsonList.map((json) => Products.fromJson(json)).toList();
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