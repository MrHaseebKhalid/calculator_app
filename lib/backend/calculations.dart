import 'package:calculator/backend/display.dart';

class Calculations {
  static solve() {
    // Shunting Yard Algorithm :
    List<String> nonExpressionList = Display.expList;
    List<String> expressionList = [];
    List<String> numberList = [];
    List<String> operatorList = [];

    String a = "";
    for (var i in nonExpressionList) {
      if ((i != "(") &&
          (i != ")") &&
          (i != "+") &&
          (i != "-") &&
          (i != "x") &&
          (i != "/")) {
        a = a + i;
      } else {
        if (a != "") {
          expressionList.add(a);
        }
        a = "";
        if (i == "x") {
          i = "*";
        }
        expressionList.add(i);
      }
    }
    if (a != "") {
      expressionList.add(a);
    }

    for (var x in expressionList) {
      if ((x != "(") &&
          (x != ")") &&
          (x != "+") &&
          (x != "-") &&
          (x != "*") &&
          (x != "/")) {
        numberList.add(x);
      } else {
        if (operatorList.isEmpty) {
          operatorList.add(x);
        } else if (x == "-") {
          while (true) {
            if (operatorList.isEmpty) {
              break;
            } else if ((operatorList.last == "+") ||
                (operatorList.last == "-") ||
                (operatorList.last == "/") ||
                (operatorList.last == "*")) {
              var lastOperator = operatorList.removeLast();
              numberList.add(lastOperator);
            } else {
              break;
            }
          }
          operatorList.add(x);
        } else if (x == "+") {
          while (true) {
            if (operatorList.isEmpty) {
              break;
            } else if ((operatorList.last == "+") ||
                (operatorList.last == "-") ||
                (operatorList.last == "/") ||
                (operatorList.last == "*")) {
              var lastOperator = operatorList.removeLast();
              numberList.add(lastOperator);
            } else {
              break;
            }
          }
          operatorList.add(x);
        } else if (x == "*") {
          while (true) {
            if (operatorList.isEmpty) {
              break;
            } else if ((operatorList.last == "/") ||
                (operatorList.last == "*")) {
              var lastOperator = operatorList.removeLast();
              numberList.add(lastOperator);
            } else {
              break;
            }
          }
          operatorList.add(x);
        } else if (x == "/") {
          while (true) {
            if (operatorList.isEmpty) {
              break;
            } else if ((operatorList.last == "/") ||
                (operatorList.last == "*")) {
              var lastOperator = operatorList.removeLast();
              numberList.add(lastOperator);
            } else {
              break;
            }
          }
          operatorList.add(x);
        } else if (x == "(") {
          operatorList.add(x);
        } else if (x == ")") {
          while (true) {
            if (operatorList.isEmpty) {
              break;
            }
            var lastOperator = operatorList.removeLast();
            if (lastOperator == ("(")) {
              break;
            }
            numberList.add(lastOperator);
          }
        }
      }
    }

    while (true) {
      if (operatorList.isEmpty) {
        break;
      } else {
        var lastOperator = operatorList.removeLast();
        numberList.add(lastOperator);
      }
    }
    List<String> expression = numberList;

    List<String> stackList = [];

    for (var x in expression) {
      if ((x != "(") &&
          (x != ")") &&
          (x != "+") &&
          (x != "-") &&
          (x != "*") &&
          (x != "/")) {
        stackList.add(x);
      } else {
        if (x == "+") {
          String answer = solveAndPush(stackList, "+");
          stackList.add(answer);
        }
        if (x == "-") {
          String answer = solveAndPush(stackList, "-");
          stackList.add(answer);
        }
        if (x == "*") {
          String answer = solveAndPush(stackList, "*");
          stackList.add(answer);
        }
        if (x == "/") {
          String answer = solveAndPush(stackList, "/");
          stackList.add(answer);
        }
      }
    }
    num result = 0;
    for (var y in stackList) {
      result = double.parse(y);
    }
    return result;
  }

  static solveAndPush(List list, String operator) {
    num secondNum = double.parse(list.removeLast());
    num firstNum = double.parse(list.removeLast());
    if (operator == "+") {
      num answer = firstNum + secondNum;
      return answer.toString();
    } else if (operator == "-") {
      num answer = firstNum - secondNum;
      return answer.toString();
    } else if (operator == "*") {
      num answer = firstNum * secondNum;
      return answer.toString();
    } else if (operator == "/") {
      num answer = firstNum / secondNum;
      return answer.toString();
    }
  }
}
