import 'package:proivdercourse/data/network/BaseApiServices.dart';
import 'package:proivdercourse/data/network/NetworkApiServices.dart';
import 'package:proivdercourse/res/components/app_urls.dart';

class AuthRepository{
 BaseApiServices _apiServices=NetworkApiService();

 Future<dynamic> loginApi(dynamic data)async{
   try{
     dynamic res=await _apiServices.getPostApiResponse(AppUrl.loginUrl,data );
     return res;
   }catch(e){
     throw e;
   }
 }
 Future<dynamic> registerApi(dynamic data)async{
   try{
     dynamic res=await _apiServices.getPostApiResponse(AppUrl.registerUrl,data );
     print(res.toString());
     return res;
   }catch(e){
     throw e;
   }
 }
}