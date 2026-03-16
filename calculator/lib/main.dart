import 'package:flutter/material.dart';

void main() {
  runApp(const PocoCalculator());
}

class PocoCalculator extends StatelessWidget {
  const PocoCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _output = "0";
  String _currentNumber = "";
  double _num1 = 0;
  double _num2 = 0;
  String _operand = "";

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _currentNumber = "";
        _num1 = 0;
        _num2 = 0;
        _operand = "";
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "×" ||
          buttonText == "÷") {
        _num1 = double.parse(_output);
        _operand = buttonText;
        _currentNumber = "";
      } else if (buttonText == ".") {
        if (!_currentNumber.contains(".")) {
          _currentNumber += buttonText;
        }
      } else if (buttonText == "=") {
        _num2 = double.parse(_output);
        if (_operand == "+") _output = (_num1 + _num2).toString();
        if (_operand == "-") _output = (_num1 - _num2).toString();
        if (_operand == "×") _output = (_num1 * _num2).toString();
        if (_operand == "÷")
          _output = (_num2 != 0) ? (_num1 / _num2).toString() : "Error";

        _num1 = 0;
        _num2 = 0;
        _operand = "";
        _currentNumber = _output;
      } else {
        _currentNumber += buttonText;
        _output = _currentNumber;
      }

      // Прибираємо .0 в кінці, якщо число ціле
      if (_output.endsWith(".0")) {
        _output = _output.substring(0, _output.length - 2);
      }
    });
  }

  Widget _buildButton(String text, Color textColor, Color bgColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            shape: const CircleBorder(), // Круглі кнопки як у POCO
            padding: const EdgeInsets.all(24),
          ),
          onPressed: () => _buttonPressed(text),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w400,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Дисплей
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Text(
                _output,
                style: const TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.w300,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          // Кнопки
          Column(
            children: [
              Row(
                children: [
                  _buildButton("C", Colors.orangeAccent, Colors.grey[900]!),
                  _buildButton("÷", Colors.orangeAccent, Colors.grey[900]!),
                  _buildButton("×", Colors.orangeAccent, Colors.grey[900]!),
                  _buildButton("⌫", Colors.orangeAccent, Colors.grey[900]!),
                ],
              ),
              Row(
                children: [
                  _buildButton("7", Colors.white, Colors.black),
                  _buildButton("8", Colors.white, Colors.black),
                  _buildButton("9", Colors.white, Colors.black),
                  _buildButton("-", Colors.orangeAccent, Colors.grey[900]!),
                ],
              ),
              Row(
                children: [
                  _buildButton("4", Colors.white, Colors.black),
                  _buildButton("5", Colors.white, Colors.black),
                  _buildButton("6", Colors.white, Colors.black),
                  _buildButton("+", Colors.orangeAccent, Colors.grey[900]!),
                ],
              ),
              Row(
                children: [
                  _buildButton("1", Colors.white, Colors.black),
                  _buildButton("2", Colors.white, Colors.black),
                  _buildButton("3", Colors.white, Colors.black),
                  _buildButton("=", Colors.white, Colors.orangeAccent),
                ],
              ),
              Row(
                children: [
                  _buildButton("%", Colors.white, Colors.black),
                  _buildButton("0", Colors.white, Colors.black),
                  _buildButton(".", Colors.white, Colors.black),
                  const Expanded(child: SizedBox()), // Пусте місце
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}
