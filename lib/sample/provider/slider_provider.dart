import 'package:flutter/widgets.dart';

class SliderProvider extends ChangeNotifier{

  double _val=1;

  double get val => _val;

  void setValue(double value){
    _val=value;
    notifyListeners();
  }
}