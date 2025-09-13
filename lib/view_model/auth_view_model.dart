import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:proivdercourse/repositories/auth_repo.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/utils/utils.dart';

class AuthViewModel with ChangeNotifier{
  final _myRepo=AuthRepository();

  bool _loading=false;

  bool get loading => _loading;

  setLoading(bool val){
    _loading=val;
    notifyListeners();
  }

  Future<void> loginApi(dynamic data,BuildContext context)async{

    setLoading(true);
    _myRepo.loginApi(data).then((val){

      setLoading(false);
      Utils().toastMessage("Login successful");
      if(kDebugMode){
        print(val.toString());
      }
      Navigator.pushNamed(context,RoutesName.home);
    }).onError((err,stackTrace){

      setLoading(false);
      Utils().toastMessage(err.toString());
      if(kDebugMode){
        print(err.toString());
      }
    });
  }

  Future<void> registerApi(dynamic data,BuildContext context )async{
    setLoading(true);
    _myRepo.registerApi(data).then((val){

      Utils().toastMessage("Register successfully");
      if(kDebugMode){
        print(val.toString());
      }
      setLoading(false);
      Navigator.pushNamed(context, RoutesName.home);
    }).onError((err,stackTrace){
      setLoading(false);
      Utils().toastMessage(err.toString());
      if(kDebugMode){
        print(err.toString());
      }
    });
  }
}