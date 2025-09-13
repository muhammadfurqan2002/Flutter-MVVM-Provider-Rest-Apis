import 'package:flutter/widgets.dart';
import 'package:flutter/foundation.dart';

class CountProvider extends ChangeNotifier{

  int _count=0;

  int get count =>_count;


  void setCount(int newCount){
    _count+=newCount;
    notifyListeners();
  }

}