import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:proivdercourse/sample/provider/favourite_provider.dart';
import 'package:provider/provider.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  final List<int> selectedItems=[];
  late final favouriteProvider=Provider.of<FavouriteProvider>(context,listen: false);
  @override
  Widget build(BuildContext context) {
    print("Build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Favourites",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount: 50,
                itemBuilder: (context,index){
              return Consumer<FavouriteProvider>(

                builder: (context,value,child) {
                  return ListTile(
                    onTap: (){
                      // setState(() {
                      //   if(selectedItems.contains(index)){
                      //       selectedItems.remove(index);
                      //   }else{
                      //     selectedItems.add(index);
                      //
                      //   }
                      // });
                      if(value.selectedItems.contains(index)){
                        value.removeItem(index);
                      }else{
                        value.addItem(index);
                      }
                    },
                    title: Text("Item"+index.toString()),
                    trailing:value.selectedItems.contains(index)?Icon(Icons.favorite): Icon(Icons.favorite_border),
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}
