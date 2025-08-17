import 'package:get/get.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorController extends GetxController {
  RxString inputValue = "".obs;
  RxString outputValue = "0".obs;
  Parser parser = Parser();

  void onPress(String value) {
    if (value == "=") {
      onResultPress(); // শুধুমাত্র রেজাল্ট বের করবে
    } else if (value == "C") {
      inputValue.value = "";
      outputValue.value = "0";
    } else if (value == "⌫") {
      if (inputValue.value.isNotEmpty) {
        inputValue.value =
            inputValue.value.substring(0, inputValue.value.length - 1);
      }
    } else {
      inputValue.value += value;
    }
  }

  void onResultPress() {
    try {
      String expression = inputValue.value.replaceAll('x', '*'); // গুণ চিহ্ন ঠিক করা
      Expression exp = parser.parse(expression);
      ContextModel contextModel = ContextModel();

      double result = exp.evaluate(EvaluationType.REAL, contextModel);
      outputValue.value = result.toString();
    } catch (e) {
      outputValue.value = "Error";
    }
  }
}
