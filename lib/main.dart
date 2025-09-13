import 'package:flutter/material.dart';
import 'package:proivdercourse/sample/provider/auth_provider.dart';
import 'package:proivdercourse/sample/provider/count_provider.dart';
import 'package:proivdercourse/sample/provider/favourite_provider.dart';
import 'package:proivdercourse/sample/provider/slider_provider.dart';
import 'package:proivdercourse/sample/provider/theme_changer.dart';
import 'package:proivdercourse/sample/provider_examples/login_screen.dart';
import 'package:proivdercourse/sample/why.dart';
import 'package:proivdercourse/utils/routes/routes.dart';
import 'package:proivdercourse/utils/routes/routes_name.dart';
import 'package:proivdercourse/view/home_screen.dart';
import 'package:proivdercourse/view/login_screen.dart';
import 'package:proivdercourse/view_model/auth_view_model.dart';
import 'package:proivdercourse/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers:[
          ChangeNotifierProvider(create: (_)=>CountProvider()),
          ChangeNotifierProvider(create: (_)=>SliderProvider()),
          ChangeNotifierProvider(create: (_)=>FavouriteProvider()),
          ChangeNotifierProvider(create: (_)=>ThemeChangerProvider()),
          ChangeNotifierProvider(create: (_)=>AuthProvider()),
          ChangeNotifierProvider(create: (_)=>AuthViewModel()),
          ChangeNotifierProvider(create: (_)=>UserViewModel()),
        ],
        child:Builder(builder: (BuildContext context){
          final themeChanger=Provider.of<ThemeChangerProvider>(context);
          return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flutter Demo',
              themeMode:themeChanger.themeMode,
              theme: ThemeData(
                brightness: Brightness.light,
                primarySwatch: Colors.purple,
                  primaryColor: Colors.red,
                iconTheme: IconThemeData(
                  color: Colors.red
                ),
                appBarTheme: AppBarTheme(
                  color: Colors.pink,
                )
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                appBarTheme: AppBarTheme(
                  color: Colors.yellow,
                )
              ),
              initialRoute: RoutesName.splashView,
            onGenerateRoute: Routes.generateRoute,
          );
        }),
    );
  }
}