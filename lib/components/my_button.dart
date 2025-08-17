import 'package:calculator_project/config/config.dart';
import 'package:calculator_project/controller/calculatorControllar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyButton extends StatelessWidget {
  final String btnName;
  final bool isFunction;
  const MyButton({super.key, required this.btnName,  this.isFunction = false});

  @override
  Widget build(BuildContext context) {
    CalculatorController calculatorController = Get.put(CalculatorController());
    return InkWell(
      onTap: () {
        calculatorController.onPress(btnName);
      },
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Center(
          child: Text(
            btnName,
            style: TextStyle(
                fontSize: 36, color: isFunction ? buttonColor : textColor),
          ),
        ),
      ),
    );
  }
}
