import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../res/components/round_button.dart';
import '../utils/routes/routes_name.dart';
import '../utils/utils.dart';
import '../view_model/auth_view_model.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController=TextEditingController();
  final passwordController=TextEditingController();

  ValueNotifier<bool> _obsecurePassword= ValueNotifier<bool>(true);

  FocusNode emailFocusNode=FocusNode();
  FocusNode passwordFocusNode=FocusNode();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    emailFocusNode.dispose();
    passwordController.dispose();
    passwordFocusNode.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final authViwModel=Provider.of<AuthViewModel>(context);
    final height=MediaQuery.of(context).size.height*1;
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            title: Text("Register"),
          ),
          body:Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  controller: emailController,
                  focusNode: emailFocusNode,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                      hintText: "Email",
                      labelText: "Email",
                      prefixIcon:Icon(Icons.email_outlined)
                  ),
                  onFieldSubmitted:(value){
                    Utils().fieldFocusChange(context, emailFocusNode, passwordFocusNode);
                  },
                ),
                SizedBox(height: 15,),
                ValueListenableBuilder(valueListenable: _obsecurePassword, builder: (context,value,child){
                  return TextFormField(
                    obscureText: _obsecurePassword.value,
                    focusNode: passwordFocusNode,
                    obscuringCharacter: "*",
                    controller: passwordController,
                    decoration: InputDecoration(
                        hintText: "Password",
                        labelText: "Password",
                        prefixIcon:Icon(Icons.lock),
                        suffixIcon:   InkWell(onTap: (){
                          _obsecurePassword.value=!_obsecurePassword.value;
                        },child: Icon( _obsecurePassword.value ? Icons.visibility_off_outlined:Icons.visibility))
                    ),
                  );
                }),

                SizedBox(height: height*.1,),

                RoundButton(loading: authViwModel.loading,onPressed: (){
                  if(emailController.text.isEmpty){
                    Utils().flushBarErrorMessage("Please enter email", context);
                  }else if(passwordController.text.isEmpty){
                    Utils().flushBarErrorMessage("Please enter password", context);
                  }else if(passwordController.text.length<6){
                    Utils().flushBarErrorMessage("Password must be greater than 6 length", context);
                  }else{
                    Map data={
                      'email':emailController.text.toString(),
                      'password':passwordController.text.toString(),
                    };
                    authViwModel.registerApi(data,context);
                    print("Api Hit");
                  }
                },text: "Register",),
                SizedBox(height: 10,),
                InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RoutesName.login);
                  },
                  child:
                  Text("Already have an account? Login"),
                )
              ],
            ),
          )
      ),
    );
  }
}
