import 'package:flutter/material.dart';

class TitleProvider extends ChangeNotifier {
  final List<String> _titles = [
    'Text Form',
    'Increment',
    'Api Data',
    'Api Images',
    'Assets Images',
    'TabView',
    'Carousel',
    'Animation'
  ];

  List<String> get items => _titles;

  void setTitleAt(int index, String value) {
    if (index < _titles.length) {
      _titles[index] = value;
      notifyListeners();
    }
  }

  String getTitleAt(int index) {
    if (index < _titles.length) {
      return _titles[index];
    } else {
      return '';
    }
  }

}
