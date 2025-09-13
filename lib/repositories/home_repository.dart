import 'package:proivdercourse/model/recipe_model.dart';

import '../data/network/BaseApiServices.dart';
import '../data/network/NetworkApiServices.dart';

class HomeRepository{

  BaseApiServices _apiServices=NetworkApiService();

  Future<RecipeModel> getRecipes()async{
    try{
      dynamic res=await _apiServices.getGetApiResponse("https://dummyjson.com/recipes");
        return RecipeModel.fromJson(res);
    }catch(e){
      throw e;
    }
  }

}