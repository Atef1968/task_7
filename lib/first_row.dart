import 'package:flutter/material.dart';
import 'core/app_colors.dart';

class FirstRow extends StatelessWidget {
  const FirstRow({
    super.key,
    required this.firstNumber,
    required this.operator,
    required this.secondNumber,
    required this.result,
  });

  final int firstNumber;
  final String operator;
  final int secondNumber;
  final int result;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 130,
      margin: const EdgeInsets.all(2),
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green, width: 6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            width: 50,
            height: 50,
            color: AppColors.primaryColor,
            
            child: Center(
              child: Text(
                '$firstNumber',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Container(
             width: 20,
            height: 50,
            color: AppColors.backgroundColor,
            child: Center(
              child: Text(
                operator,
                style: const TextStyle(color: AppColors.whiteColor,fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Container(
             width: 50,
            height: 50,
            color: AppColors.primaryColor,
            child: Center(
              child: Text(
                '$secondNumber',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Container(
             width: 20,
            height: 50,
            color: AppColors.backgroundColor,
            child: Center(
              child: const Text(
                '=',
                style: TextStyle(color: AppColors.whiteColor,fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Container(
             width: 50,
            height: 50,
            color: AppColors.primaryColor,
            child: Center(
              child: Text(
                '$result',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}