
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
   StartScreen( this.startQuiz,{super.key});

   final Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
               Image.asset(
              'assets/images/quiz-logo.png',
              width: 200,
              height: 200,
             color: Color.fromARGB(255, 153, 135, 135),),//another way to apply oppacity




            // Opacity(
            //   opacity: 0.5,
            // child:  Image.asset(
            //   'assets/images/quiz-logo.png',
            //   width: 200,
            //   height: 200,
            // ),
            // ),
            

            const SizedBox(height: 20),

            const Text(
              'Learn Flutter the fun way!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),

            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(onPressed: startQuiz,
            icon: Icon(Icons.arrow_right_alt),
             label:
            const Text('Start Quiz', style: TextStyle(color: Colors.white),))
          ],
        ),
      ),
    );
  }
}
