import 'package:flutter/material.dart';
// Removed dependency on `math_expressions` package to avoid missing package URI.
// A simple expression evaluator is implemented below to support + - * / and decimals.



class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Simple string to store the math equation typed by the user
  String userInput = "";

  // 1. Function to handle standard number and operator button taps
  void addValue(String value) {
    setState(() {
      if (userInput == "Error") {
        userInput = ""; // Clear error if starting a new calculation
      }
      userInput += value;
    });
  }

  // 2. Function to clear the entire screen (C button)
  void clearValue() {
    setState(() {
      userInput = "";
    });
  }

  // 3. Function to delete the very last character (Backspace button)
  void deleteLastValue() {
    if (userInput.isNotEmpty) {
      setState(() {
        userInput = userInput.substring(0, userInput.length - 1);
      });
    }
  }

  // 4. Function to calculate the math expression (= button)
  void calculateResult() {
    setState(() {
      try {
        if (userInput.isEmpty) {
          userInput = "0";
          return;
        }

        double answer = evaluateExpression(userInput);
        // Remove trailing .0 for whole numbers
        if (answer == answer.toInt()) {
          userInput = answer.toInt().toString();
        } else {
          userInput = answer.toString();
        }
      } catch (e) {
        userInput = "Error";
      }
    });
  }

  // Simple expression evaluator using Shunting-yard algorithm and RPN evaluation.
  double evaluateExpression(String expr) {
    // Tokenize
    final tokens = <String>[];
    final buffer = StringBuffer();
    for (int i = 0; i < expr.length; i++) {
      final ch = expr[i];
      if (ch == ' ') continue;
      if (isDigit(ch) || ch == '.') {
        buffer.write(ch);
      } else {
        if (buffer.isNotEmpty) {
          tokens.add(buffer.toString());
          buffer.clear();
        }
        tokens.add(ch);
      }
    }
    if (buffer.isNotEmpty) tokens.add(buffer.toString());

    int prec(String op) {
      if (op == '+' || op == '-') return 1;
      if (op == '*' || op == '/') return 2;
      return 0;
    }

    bool isOperator(String s) => s == '+' || s == '-' || s == '*' || s == '/';

    // Shunting-yard -> output queue (RPN)
    final output = <String>[];
    final ops = <String>[];
    for (final t in tokens) {
      if (t.isEmpty) continue;
      if (isOperator(t)) {
        while (ops.isNotEmpty &&
            isOperator(ops.last) &&
            prec(ops.last) >= prec(t)) {
          output.add(ops.removeLast());
        }
        ops.add(t);
      } else if (t == '(') {
        ops.add(t);
      } else if (t == ')') {
        while (ops.isNotEmpty && ops.last != '(') output.add(ops.removeLast());
        if (ops.isNotEmpty && ops.last == '(') ops.removeLast();
      } else {
        // number
        output.add(t);
      }
    }
    while (ops.isNotEmpty) output.add(ops.removeLast());

    // Evaluate RPN
    final stack = <double>[];
    for (final t in output) {
      if (isOperator(t)) {
        if (stack.length < 2) throw FormatException('Invalid expression');
        final b = stack.removeLast();
        final a = stack.removeLast();
        double res;
        switch (t) {
          case '+':
            res = a + b;
            break;
          case '-':
            res = a - b;
            break;
          case '*':
            res = a * b;
            break;
          case '/':
            res = a / b;
            break;
          default:
            throw FormatException('Unknown operator');
        }
        stack.add(res);
      } else {
        stack.add(double.parse(t));
      }
    }
    if (stack.length != 1) throw FormatException('Invalid expression');
    return stack.first;
  }

  bool isDigit(String ch) => RegExp(r'^[0-9]$').hasMatch(ch);

  // A helper function to create buttons easily without duplicating style code
  Widget myCalculatorButton({
    required String label,
    required VoidCallback onTap,
    Color color = Colors.blueAccent,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.pinkAccent,
      ),
      body: Column(
        children: [
          // Display Screen Section
          Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.centerRight,
            child: Text(
              userInput.isEmpty ? "0" : userInput,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),

          const Divider(),

          // Keypad Grid Section
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                // Row 1
                myCalculatorButton(label: "7", onTap: () => addValue("7")),
                myCalculatorButton(label: "8", onTap: () => addValue("8")),
                myCalculatorButton(label: "9", onTap: () => addValue("9")),
                myCalculatorButton(
                  label: "/",
                  onTap: () => addValue("/"),
                  color: Colors.orange,
                ),

                // Row 2
                myCalculatorButton(label: "4", onTap: () => addValue("4")),
                myCalculatorButton(label: "5", onTap: () => addValue("5")),
                myCalculatorButton(label: "6", onTap: () => addValue("6")),
                myCalculatorButton(
                  label: "*",
                  onTap: () => addValue("*"),
                  color: Colors.orange,
                ),

                // Row 3
                myCalculatorButton(label: "1", onTap: () => addValue("1")),
                myCalculatorButton(label: "2", onTap: () => addValue("2")),
                myCalculatorButton(label: "3", onTap: () => addValue("3")),
                myCalculatorButton(
                  label: "-",
                  onTap: () => addValue("-"),
                  color: Colors.orange,
                ),

                // Row 4
                myCalculatorButton(label: "0", onTap: () => addValue("0")),
                myCalculatorButton(label: ".", onTap: () => addValue(".")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: deleteLastValue,
                  child: const Icon(Icons.backspace),
                ),
                myCalculatorButton(
                  label: "+",
                  onTap: () => addValue("+"),
                  color: Colors.orange,
                ),

                // Row 5 (Actions)
                myCalculatorButton(
                  label: "C",
                  onTap: clearValue,
                  color: Colors.grey,
                ),
                myCalculatorButton(
                  label: "=",
                  onTap: calculateResult,
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
