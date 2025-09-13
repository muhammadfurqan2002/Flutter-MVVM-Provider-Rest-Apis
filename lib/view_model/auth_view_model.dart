import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:proivdercourse/repositories/auth_repo.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/utils/utils.dart';
import 'package:proivdercourse/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

import '../model/user_model.dart';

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
    _myRepo.loginApi(data).then((val) async {

      setLoading(false);

      Utils().toastMessage("Login successful");

      // Convert response into UserModel (make sure you have fromJson)
        final user = UserModel.fromJson(val);

        // Save to SharedPreferences
        final userVM = Provider.of<UserViewModel>(context, listen: false);

        await userVM.saveUser(user);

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