import 'package:flutter/material.dart';
import 'package:task_7/reset_button.dart';
import 'core/app_colors.dart';
import 'core/app_text.dart';
import 'first_row.dart';
import 'dart:math';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  int firstNumber = 0;
  int secondNumber = 0;
  String operator = '';
  int result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        top: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FirstRow(
              firstNumber: firstNumber,
              operator: operator,
              secondNumber: secondNumber,
              result: result,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  AppText.firstNum,
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  AppText.secondNum,
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      firstNumber++;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whiteColor,
                    foregroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                  child: const Text('+', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      firstNumber--;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whiteColor,
                    foregroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                  child: const Text('-', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      secondNumber++;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whiteColor,
                    foregroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                  child: const Text('+', style: TextStyle(fontSize: 20)),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      secondNumber--;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whiteColor,
                    foregroundColor: AppColors.primaryColor,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(20),
                  ),
                  child: const Text('-', style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '+';
                          result = firstNumber + secondNumber;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '+ Addition',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '*';
                          result = firstNumber * secondNumber;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '* Multiplication',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '^';
                          result = pow(firstNumber, secondNumber).toInt();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '^ Exponentioan',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 20),




                Column(  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '-';
                          result = firstNumber - secondNumber;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '- Subtraction',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '/';
                           result = ( secondNumber != 0) ? (firstNumber ~/ secondNumber) : 0;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '/ Division',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          operator = '%';
                          result = firstNumber % secondNumber;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.whiteColor,
                        foregroundColor: AppColors.backgroundColor,
                        shape: StadiumBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        '% Modulus',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ]),
              ],
            ),
            const SizedBox(height: 40),
            ResetButton(
              onReset: () {
                firstNumber = 0;
                secondNumber = 0;
                operator = '';
                result = 0;
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
