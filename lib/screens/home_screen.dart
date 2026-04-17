import 'package:calculator/logic/calculator_logic.dart';
import 'package:calculator/widgets/calc_button.dart';
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CalculatorLogic _logic = CalculatorLogic();

  @override
  void dispose() {
    _logic.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _logic,
          builder: (context, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${_logic.savedNumber} ${_logic.savedOperator}",
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _logic.result,
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            CalcButton(
                              title: "AC",
                              backGround: AppColors.grey,
                              text: AppColors.white,
                              onButtonClick: _logic.clearData,
                            ),
                            CalcButton(
                              title: "",
                              backGround: AppColors.grey,
                              text: AppColors.white,
                              isIcon: true,
                              onButtonClick: _logic.deleteDigit,
                            ),
                            CalcButton(
                              title: "/",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: _logic.onOperatorClick,
                            ),
                            CalcButton(
                              title: "*",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: _logic.onOperatorClick,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            CalcButton(
                                title: "7", onButtonClick: _logic.onDigitClick),
                            CalcButton(
                                title: "8", onButtonClick: _logic.onDigitClick),
                            CalcButton(
                                title: "9", onButtonClick: _logic.onDigitClick),
                            CalcButton(
                              title: "-",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: _logic.onOperatorClick,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        CalcButton(
                                            title: "4",
                                            onButtonClick: _logic.onDigitClick),
                                        CalcButton(
                                            title: "5",
                                            onButtonClick: _logic.onDigitClick),
                                        CalcButton(
                                            title: "6",
                                            onButtonClick: _logic.onDigitClick),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        CalcButton(
                                            title: "1",
                                            onButtonClick: _logic.onDigitClick),
                                        CalcButton(
                                            title: "2",
                                            onButtonClick: _logic.onDigitClick),
                                        CalcButton(
                                            title: "3",
                                            onButtonClick: _logic.onDigitClick),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        CalcButton(
                                            title: "0",
                                            flex: 2,
                                            onButtonClick: _logic.onDigitClick),
                                        CalcButton(
                                            title: ".",
                                            onButtonClick: _logic.onDigitClick),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  CalcButton(
                                    title: "+",
                                    backGround: AppColors.darkBlue,
                                    text: AppColors.white,
                                    onButtonClick: _logic.onOperatorClick,
                                  ),
                                  CalcButton(
                                    title: "=",
                                    backGround: AppColors.lightBlue,
                                    text: AppColors.white,
                                    onButtonClick: _logic.onEqualClicked,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
