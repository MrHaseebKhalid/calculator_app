import 'package:calculator/backend/calculations.dart';
import 'package:calculator/backend/history.dart';
import 'package:calculator/widgets/text_feild.dart';

class Display {
  static List<String> expList = [];
  static num? result;
  static String finalResult = "";

  static addValue(String value) {
    expList.add(value);
    MyTextFeild.firstNumber.text = MyTextFeild.firstNumber.text + value;
    if ((expList.last != "/") &&
        (expList.last != "x") &&
        (expList.last != "+") &&
        (expList.last != "-") &&
        (expList.last != ".") &&
        (expList.last != "(")) {
      if ((expList.contains("/") ||
              expList.contains("x") ||
              expList.contains("+") ||
              expList.contains("-")) &&
          (!expList.contains("(") || expList.contains(")"))) {
        result = Calculations.solve();
        if (result.runtimeType == double) {
          MyTextFeild.secondNumber.text = result!.toStringAsFixed(3);
        } else {
          MyTextFeild.secondNumber.text = result!.toString();
        }
      }
    }
  }

  static addToHistory() {
    if (result != null) {
      String input = "";
      for (var x in expList) {
        input = input + x;
      }
      if (result.runtimeType == double) {
        finalResult = result!.toStringAsFixed(3);
      } else {
        finalResult = result!.toString();
      }
      History.addHistory(input, finalResult);
      result = null;
    }
  }

  static removeLastOne() {
    if (expList.isNotEmpty) {
      expList.removeLast();
      String newShow = "";
      if (expList.isNotEmpty) {
        for (var x in expList) {
          newShow = newShow + x;
        }
        MyTextFeild.firstNumber.text = newShow;
        if ((expList.last != "/") &&
            (expList.last != "x") &&
            (expList.last != "+") &&
            (expList.last != "-") &&
            (expList.last != ".") &&
            (expList.last != "(")) {
          if ((expList.contains("/") ||
                  expList.contains("x") ||
                  expList.contains("+") ||
                  expList.contains("-")) &&
              (!expList.contains("(") || expList.contains(")"))) {
            result = Calculations.solve();
            if (result.runtimeType == double) {
              MyTextFeild.secondNumber.text = result!.toStringAsFixed(3);
            } else {
              MyTextFeild.secondNumber.text = result!.toString();
            }
          } else if (!(expList.contains("/") ||
              expList.contains("x") ||
              expList.contains("+") ||
              expList.contains("-"))) {
            var result = "";
            MyTextFeild.secondNumber.text = result;
          }
        }
      } else if (expList.isEmpty) {
        MyTextFeild.firstNumber.text = "";
      }
    }
  }

  static clearAll() {
    expList = [];
    MyTextFeild.firstNumber.text = "";
    MyTextFeild.secondNumber.text = "";
  }
}
