import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget{
AnswerButton({required this.answerText,required this.onTap,super.key});
  final String answerText;
  final void Function() onTap;


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
            style:ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 40,vertical: 10),
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              
              ),
            
            ),

      child: Text(answerText),
    );

 }

}