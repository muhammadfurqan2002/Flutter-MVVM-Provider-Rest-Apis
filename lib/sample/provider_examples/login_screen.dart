// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:proivdercourse/sample/provider/auth_provider.dart';
// import 'package:provider/provider.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final emailController=TextEditingController();
//   final passwordController=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     final authProvider=Provider.of<AuthProvider>(context);
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             TextFormField(
//               controller: emailController,
//               decoration: InputDecoration(
//                 hintText: "Email"
//               ),
//             ),
//             TextFormField(
//               controller: passwordController,
//               decoration: InputDecoration(
//                 hintText: "Password"
//               ),
//             ),
//             SizedBox(height: 15,),
//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton(
//
//                   onPressed: (){
//                     authProvider.login(emailController.text.toString(), passwordController.text.toString());
//                   }, child: authProvider.loading?CircularProgressIndicator(): Text("Login")),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
