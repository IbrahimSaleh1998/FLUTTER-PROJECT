
import 'package:flutter/material.dart';
import 'package:quizapp/answer_button.dart';
import 'package:quizapp/data/question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen(this.onSelectAnswer, {super.key});
final void Function(String answer) onSelectAnswer;
  @override
  State<QuestionScreen> createState() {
    return _QuestionScreenState();

  }
}


class _QuestionScreenState extends State<QuestionScreen> {
var currentQuestionIndex = 0;


// void answerQuestion(String selectedAnswer) {
//   widget.onSelectAnswer(questions[currentQuestionIndex].getShuffledAnswers()[0]);
//   setState(() {
//     currentQuestionIndex++;
//   });
// }
void answerQuestion(String selectedAnswer) {
  widget.onSelectAnswer(selectedAnswer);

  setState(() {
    currentQuestionIndex++;
  });
}
  @override
  Widget build( context) {

    final currentQuestion = questions[currentQuestionIndex];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                
              ),

              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ...currentQuestion.getShuffledAnswers().map((answer) {
              return AnswerButton(
                answerText: answer,
                onTap: () {
                  answerQuestion(answer);
                  print('Answer chosen: $answer');
                },
              );
              
            }),
          ],
          
        ),
      ),
      
    );
    
  }
}

