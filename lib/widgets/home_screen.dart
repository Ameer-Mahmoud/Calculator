import 'package:calculator/widgets/calc_button.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  static const routeName ="home";

  State<StatefulWidget> createState(){
    return HomeScreenState();
  }
  }
  class HomeScreenState extends State<HomeScreen> {
    String result = "";

    onDigitClick(String digital){
      if(digital == "."){
        if(!result.contains(".")){
          setState(() {
            result += digital;
          });
        }

      }else {
        setState(() {
          result += digital;
        });
      }
    }
    onOperatorClick(String operator){
      if(savedNumber.isEmpty){
        setState(() {
          savedNumber = result;
          savedOperator = operator;
          result = '';
        });
      }else{

        String rhs = result;
        double resultCalculate = calculate(double.parse(savedNumber), savedOperator, double.parse(rhs));
        setState(() {
          savedNumber = resultCalculate.toString();
          savedOperator = operator;
          result = "";
        });
      }
      }
      onEqualClicked (String operator){
      if(savedNumber.isNotEmpty){
        if(result.isEmpty){
          setState(() {
            result = savedNumber;
            savedNumber = "";
            savedOperator = "";
          });
        }else{
          String rhs = result;
          double resultCalculate = calculate(double.parse(savedNumber), savedOperator, double.parse(rhs));
          setState(() {
            result = resultCalculate.toString();
            savedNumber = "";
            savedOperator = "";
          });

        }

      }
      }
      clearData(String title){
      setState(() {
        result = "";
        savedNumber = "";
        savedOperator = '';
      });
      }
    deleteDigit(String _) {
      setState(() {
        if (result.isNotEmpty) {
          result = result.substring(0, result.length - 1);
        }
      });
    }
    double calculate (double lhs, String operator , double rhs){
      if(operator == "+"){
        return lhs + rhs ;
      }else if(operator == "-"){
        return lhs - rhs;
      }else if(operator == "*") {
        return lhs * rhs;
      }else {
        return lhs / rhs;
      }
    }
    String savedOperator = "";
    String savedNumber = "";

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: AppColors.dark,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.centerRight,
                  child: Column(
                    children: [
                      Text("$savedNumber $savedOperator",style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white
                      ),),
                      Spacer(),
                      Text(result, style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white
                      ),),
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
                          CalcButton(title: "AC",
                            backGround: AppColors.grey,
                            text: AppColors.white,
                            onButtonClick: clearData,),
                          CalcButton(title: "",
                              backGround: AppColors.grey,
                              text: AppColors.white,
                              isIcon: true,
                              onButtonClick: deleteDigit),
                          CalcButton(title: "/",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: onOperatorClick),
                          CalcButton(title: "*",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: onOperatorClick),

                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          CalcButton(title: "7", onButtonClick: onDigitClick),
                          CalcButton(title: "8", onButtonClick: onDigitClick),
                          CalcButton(title: "9", onButtonClick: onDigitClick),
                          CalcButton(title: "-",
                              backGround: AppColors.darkBlue,
                              text: AppColors.white,
                              onButtonClick: onOperatorClick),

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
                                      CalcButton(title: "4",
                                          onButtonClick: onDigitClick),
                                      CalcButton(title: "5",
                                          onButtonClick: onDigitClick),
                                      CalcButton(title: "6",
                                          onButtonClick: onDigitClick),


                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      CalcButton(title: "1",
                                          onButtonClick: onDigitClick),
                                      CalcButton(title: "2",
                                          onButtonClick: onDigitClick),
                                      CalcButton(title: "3",
                                          onButtonClick: onDigitClick),


                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      CalcButton(title: "0",
                                          flex: 2,
                                          onButtonClick: onDigitClick),
                                      CalcButton(title: ".",
                                          onButtonClick: onDigitClick),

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
                                CalcButton(title: "+",
                                    backGround: AppColors.darkBlue,
                                    text: AppColors.white,
                                    onButtonClick: onOperatorClick),
                                CalcButton(title: "=",
                                    backGround: AppColors.lightBlue,
                                    text: AppColors.white,
                                    onButtonClick: onEqualClicked)
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),

      );
    }

  }




