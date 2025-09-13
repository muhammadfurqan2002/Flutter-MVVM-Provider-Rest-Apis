import 'package:flutter/cupertino.dart';
import 'package:proivdercourse/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserViewModel with ChangeNotifier{
      Future<bool> saveUser(UserModel user)async{
        final SharedPreferences sp=await SharedPreferences.getInstance();
        sp.setString("token", user.token.toString());
        sp.setString("name", user.user!.name.toString());
        notifyListeners();
        return true;
      }

      Future<UserModel> getUser() async {
        final SharedPreferences sp=await SharedPreferences.getInstance();

        return UserModel(
          token: sp.getString("token"),
          user:User(
            name: sp.getString("name")
          )
        );
      }

      Future<bool> remove()async{
        final SharedPreferences sp=await SharedPreferences.getInstance();
        return sp.clear();
      }
}