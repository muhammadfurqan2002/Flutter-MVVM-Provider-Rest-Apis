import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:proivdercourse/data/response/api_response.dart';
import 'package:proivdercourse/model/recipe_model.dart';
import 'package:proivdercourse/repositories/home_repository.dart';

class HomeViewModel with ChangeNotifier{
  final _homeRepo=HomeRepository();

  ApiResponse<RecipeModel> recipesList=ApiResponse.loading();

  setRecipeList(ApiResponse<RecipeModel> response){
    recipesList=response;
    notifyListeners();
  }

  Future<void> fetchRecipes()async{
    setRecipeList(ApiResponse.loading()) ;
    _homeRepo.getRecipes().then((val){
      setRecipeList(ApiResponse.completed(val)) ;
      }).onError((err,stackTrace){
      setRecipeList(ApiResponse.error(err.toString())) ;
        if(kDebugMode){
          print(err.toString());
        }
      });
  }
}