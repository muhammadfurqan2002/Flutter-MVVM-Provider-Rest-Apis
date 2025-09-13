import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils{



  void fieldFocusChange(BuildContext context,FocusNode current,FocusNode next){
      current.unfocus();
      FocusScope.of(context).requestFocus(next);
  }


  toastMessage(String msg){
    Fluttertoast.showToast(msg: msg,
    backgroundColor: Colors.green,
      toastLength: Toast.LENGTH_SHORT
    );
  }

  void flushBarErrorMessage(String message,BuildContext context){
    showFlushbar(context: context, flushbar: Flushbar(
      message: message,
      backgroundColor: Colors.red,
      forwardAnimationCurve: Curves.decelerate,
      margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
     padding: EdgeInsets.all(15),
      flushbarPosition: FlushbarPosition.TOP,
      reverseAnimationCurve: Curves.easeInOut,
      positionOffset: 20,
      icon: Icon(Icons.error_outline_sharp,color: Colors.white,),
      duration: Duration(seconds: 3),
    )..show(context));
  }

  snackBar(String message,BuildContext context){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}