import 'package:flutter/material.dart';

class FavouriteProvider extends ChangeNotifier{
  List<int> _selectItems=[];

  List<int> get selectedItems =>_selectItems;

  void addItem(int index){
    _selectItems.add(index);
    notifyListeners();
  }
  void removeItem(int index){
    _selectItems.remove(index);
    notifyListeners();
  }
}