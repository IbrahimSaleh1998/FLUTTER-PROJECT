// import 'package:flutter/material.dart';
// import 'package:quizapp/data/question.dart';
// import 'package:quizapp/question_summary.dart';
// class ResultsScreen extends StatelessWidget{

// ResultsScreen({super.key,
// required this. chosenAnswer});
//  List<String> chosenAnswer = [];


//  List<Map <String,Object>> getSummarData(){

// final List<Map<String,Object>> summary = [];

// for(var i=0; i<chosenAnswer.length; i++){
//  summary.add({
//   'question_index': i,
//   'question': questions[i].text,
//   'correct_answer': questions[i].answers[0],
//   'user_answer': chosenAnswer[i],
//  });
// }
// return summary;

//  }

// @override
// Widget build(BuildContext context) {

//     return 
//     SizedBox(
//       width: double.infinity,
//       child: Container(
//         margin : const EdgeInsets.all(40),
//         child:Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children:[
//               QuestionSummary(getSummarData()),
//             Text('List of your questions and answers:'),
//             SizedBox(height: 30,),
//             TextButton(child: Text('Restart Quiz'), onPressed: () {})
//           ]
//         )
//       )

//     );
//   }

// }



import 'package:flutter/material.dart';
import 'package:quizapp/data/question.dart';
import 'package:quizapp/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  ResultsScreen({
    super.key,
    required this.chosenAnswer,
  });

  final List<String> chosenAnswer;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswer[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
      final DataSummary = getSummaryData();
    final numberOfTotalQuestions = questions.length;
    final numberOfCorrectQuestions = DataSummary.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('List of your questions and answers:'),
            Text('You have answered $numberOfCorrectQuestions of $numberOfTotalQuestions questions correctly:'),

            const SizedBox(height: 30),

            QuestionSummary(getSummaryData()),

            const SizedBox(height: 30),

            TextButton(
              onPressed: () {},
              child: const Text('Restart Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
