import 'package:flutter/foundation.dart';

class CalculatorLogic extends ChangeNotifier {
  String _result = "";
  String _savedNumber = "";
  String _savedOperator = "";

  String get result => _result;
  String get savedNumber => _savedNumber;
  String get savedOperator => _savedOperator;

  void onDigitClick(String digit) {
    if (digit == ".") {
      if (!_result.contains(".")) {
        _result += digit;
        notifyListeners();
      }
    } else {
      _result += digit;
      notifyListeners();
    }
  }

  void onOperatorClick(String operator) {
    if (_savedNumber.isEmpty) {
      if (_result.isNotEmpty) {
        _savedNumber = _result;
        _savedOperator = operator;
        _result = '';
        notifyListeners();
      }
    } else {
      if (_result.isNotEmpty) {
        String rhs = _result;
        double resultCalculate = _calculate(
            double.parse(_savedNumber), _savedOperator, double.parse(rhs));
        _savedNumber = resultCalculate.toString();
        _savedOperator = operator;
        _result = "";
        notifyListeners();
      } else {
        _savedOperator = operator;
        notifyListeners();
      }
    }
  }

  void onEqualClicked(String operator) {
    if (_savedNumber.isNotEmpty) {
      if (_result.isEmpty) {
        _result = _savedNumber;
        _savedNumber = "";
        _savedOperator = "";
      } else {
        String rhs = _result;
        double resultCalculate = _calculate(
            double.parse(_savedNumber), _savedOperator, double.parse(rhs));
        _result = resultCalculate.toString();
        _savedNumber = "";
        _savedOperator = "";
      }
      notifyListeners();
    }
  }

  void clearData(String title) {
    _result = "";
    _savedNumber = "";
    _savedOperator = '';
    notifyListeners();
  }

  void deleteDigit(String _) {
    if (_result.isNotEmpty) {
      _result = _result.substring(0, _result.length - 1);
      notifyListeners();
    }
  }

  double _calculate(double lhs, String operator, double rhs) {
    if (operator == "+") {
      return lhs + rhs;
    } else if (operator == "-") {
      return lhs - rhs;
    } else if (operator == "*") {
      return lhs * rhs;
    } else {
      return lhs / rhs;
    }
  }
}
