import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Why extends StatefulWidget {
  const Why({super.key});

  @override
  State<Why> createState() => _WhyState();
}

class _WhyState extends State<Why> {
  int count=0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer.periodic(Duration(seconds: 1), (event){
      count++;
      // print(count);
      setState(() {

      });
    });
  }
  @override
  Widget build(BuildContext context) {
    print("build"+count.toString());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Provider"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(count.toString()),
          )
        ],
      ),
    );
  }
}
