import 'package:calculator_project/components/my_button.dart';
import 'package:calculator_project/config/config.dart';
import 'package:calculator_project/controller/calculatorControllar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    CalculatorController Calculatorcontrollar = Get.put(CalculatorController());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Display Section
            Expanded(
              flex: 2,
              child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Obx(
                            () => Text(
                              Calculatorcontrollar.inputValue.value,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: buttonColor,
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Obx(
                            () => Text(
                              Calculatorcontrollar.outputValue.value,
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  )),
            ),
            Divider(),

            // Buttons Section
            Expanded(
              flex: 5,
              child: Container(
                color: whiteColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Backspace Row
                    // First Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButton(btnName: 'C', isFunction: true),
                        MyButton(btnName: '%', isFunction: true),
                        MyButton(btnName: '/', isFunction: true),
                       IconButton(onPressed: (){
                         Calculatorcontrollar.onPress("⌫");
                       }, icon: Icon(Icons.backspace))
                       // MyButton(btnName: '', isFunction: true),
                      ],
                    ),

                    // Second Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButton(btnName: '7'),
                        MyButton(btnName: '8'),
                        MyButton(btnName: '9'),
                        MyButton(btnName: 'x', isFunction: true),
                      ],
                    ),

                    // Third Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButton(btnName: '4'),
                        MyButton(btnName: '5'),
                        MyButton(btnName: '6'),
                        MyButton(btnName: '-', isFunction: true),
                      ],
                    ),

                    // Fourth Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButton(btnName: '1'),
                        MyButton(btnName: '2'),
                        MyButton(btnName: '3'),
                        MyButton(btnName: '+', isFunction: true),
                      ],
                    ),

                    // Fifth Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MyButton(btnName: '0'),
                        MyButton(btnName: '.'),
                        MyButton(btnName: '00'),
                        MyButton(btnName: '=', isFunction: true),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



