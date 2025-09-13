import 'package:flutter/material.dart';
import 'package:proivdercourse/res/components/color.dart';

class RoundButton extends StatelessWidget {
  final String? text;
  final VoidCallback onPressed;
  final bool loading;
  const RoundButton({super.key,this.text,required
  this.onPressed,this.loading=false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 200,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.circular(20)
        ),
        child: Center(child: loading ?CircularProgressIndicator(color: Colors.white,): Text(text.toString(),style: TextStyle(
          color: AppColors.whiteColor
        ),)),
      ),
    );
  }
}
