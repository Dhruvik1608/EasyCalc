import 'package:get/get.dart';
import 'package:math_expressions/math_expressions.dart';

class DashboardController extends GetxController {
  var userInput = ' '.obs;
  var answer = '0'.obs;

  final List<String> buttons = [
    'C',
    'DEL',
    ' % ',
    ' / ',
    '7',
    '8',
    '9',
    ' x ',
    '4',
    '5',
    '6',
    ' - ',
    '1',
    '2',
    '3',
    ' + ',
    '0',
    '00',
    '.',
    '=',
  ];

  void equalPressed() {
    String finaluserinput = userInput.value;
    finaluserinput = userInput.value.replaceAll('x', '*');

    Parser p = Parser();
    Expression exp = p.parse(finaluserinput);
    ContextModel cm = ContextModel();
    double eval = exp.evaluate(EvaluationType.REAL, cm);
    answer.value = eval.toString();
  }
}
