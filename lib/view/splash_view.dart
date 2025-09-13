import 'package:flutter/material.dart';
import 'package:proivdercourse/view/services/splash_services.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  
  SplashServices splashServices=SplashServices();
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashServices.checkAuthentication(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Splash Screen",style: TextStyle(fontSize: 38,color: Colors.black.withOpacity(0.5)),),
      ),
    );
  }
}
