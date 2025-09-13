import 'package:flutter/material.dart';
import 'package:proivdercourse/data/response/status.dart';
import 'package:proivdercourse/model/recipe_model.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/view_model/home_view_model.dart';
import 'package:proivdercourse/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeViewModel homeViewModel=HomeViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeViewModel.fetchRecipes();
  }
  @override
  Widget build(BuildContext context) {
    final userPreference=Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
      InkWell(child: Text("Logout"),onTap: (){
      userPreference.remove().then((val){
        Navigator.pushNamed(context, RoutesName.login);
      });
    },) ,
        ],
      ),
      body:ChangeNotifierProvider<HomeViewModel>(
          create: (BuildContext context)=>homeViewModel,
          child:Consumer<HomeViewModel>(builder: (context,value,_){
            switch(value.recipesList.status){
              case Status.LOADING:
                return CircularProgressIndicator();
              case Status.ERROR:
                return Text(value.recipesList.message.toString());
              case Status.COMPLETED:
                return ListView.builder(
                    itemCount: value.recipesList.data!.recipes!.length,
                    itemBuilder: (context,index){
                  return Container(
                    height: 10,
                    width: 500,
                    color: Colors.teal,
                  );
                });
              case null: // 👈 handle the null case
                return SizedBox.shrink(); // empty widget
            }

        })
      ),
    );
  }
}
