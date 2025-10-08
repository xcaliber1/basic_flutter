import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class TextProvider extends ChangeNotifier {

   List<String> _items = [
     'Product 1', 'Product 2', 'Product 3',
     'Product 4', 'Product 5', 'Product 6'];


   List<String> get items => _items;

  set items(List<String> value) {
    _items = value;
    notifyListeners();
  }

   String get prod1 => _items.length > 0 ? _items[0] : '';
   set prod1(String value) {
     while (_items.length < 2);
     _items[0] = value;
     notifyListeners();
   }

   String get prod2 => _items.length > 1 ? _items[1] : '';
   set prod2(String value) {
     while (_items.length < 2);
     _items[1] = value;
     notifyListeners();
   }

   String get prod3 => _items.length > 2 ? _items[2] : '';
   set prod3(String value) {
     while (_items.length < 3);
     _items[2] = value;
     notifyListeners();
   }

   void removeAt(int index) {
     _items.removeAt(index);
     notifyListeners();
   }


}