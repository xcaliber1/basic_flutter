import 'package:basic/model/data.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'dart:convert';

class Authorprovider with ChangeNotifier {
  List<MyData> _data = [];
  bool _isLoading = false;
  String? _error;

  List<MyData> get data => _data;
  bool get isLoading => _isLoading;
  String? get error => _error;

  get firstName => null;

  get lastName => null;

  get id => null;


  Future<void> fetchData() async{
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://fakerestapi.azurewebsites.net/api/v1/Authors'));
      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        _data = jsonList.map((json) => MyData.fromJson(json)).toList();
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

  Future<void> sendDataToInternet(
      {required int id, required String firstName, required String lastName}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://fakerestapi.azurewebsites.net/api/v1/Authors'), // Replace with your API endpoint
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, dynamic>{
          'id': id,
          'firstName': firstName,
          'lastName': lastName,
        }),
      );

      if (response.statusCode == 200) {
        // Handle successful response
        print('Data sent successfully: ${response.body}');
      } else {
        _error = 'Failed to send data: ${response.statusCode}';
      }
    } catch (e) {
      _error = 'Error sending data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}