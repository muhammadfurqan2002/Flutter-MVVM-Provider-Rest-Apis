import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:proivdercourse/model/user_model.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/view_model/user_view_model.dart';

class SplashServices{

  Future<UserModel> getUserData ()=>UserViewModel().getUser();

  void checkAuthentication(BuildContext context){
    getUserData().then((val){
      if(val.token==null || val.token==''){
        Navigator.pushNamed(context, RoutesName.login);
      }else{
        Navigator.pushNamed(context, RoutesName.home);
      }
    }).onError((error,stackTrace){
        if(kDebugMode){
          print(error.toString());
        }
    });
  }

}