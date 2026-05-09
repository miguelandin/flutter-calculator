import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SuperCalc',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber, brightness: Brightness.dark),
      ),
      home: const MyHomePage(title: 'Super Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _display = "0";
  double _num1 = 0;
  String _op = "";
  bool _waitingNum2 = false;
  String _ans = "0";
  bool _calculated = false;

  void _displayToOp(String op) {
    setState(() {
      if (!_waitingNum2) {
        _num1 = double.parse(_display);
        _display = "0";
        _op = op;
        _waitingNum2 = true;
      }
    });
  }

  void _calculate() {
    double num2 = double.parse(_display);
    double res = switch (_op) {
      "+" => _num1 + num2,
      "-" => _num1 - num2,
      "*" => _num1 * num2,
      "÷" => _num1 / num2,
      _ => 0,
    };
    setState(() {
      _ans = res % 1 == 0 ? res.toInt().toString() : res.toString();
      _display = _ans;
      _op = "";
      _waitingNum2 = false;
      _calculated = true;
    });
  }

  void _onButtonPressed(String text) {
    if (double.tryParse(text) != null) {
      setState(() {
        if (_display == "0" || _calculated) {
          _display = text;
          _calculated = false;
        } else {
          _display += text;
        }
      });
      return;
    }
    switch (text) {
      case ".":
        setState(() => _display += text);
      case "C":
        setState(() {
          if (_display == "0") {
            _waitingNum2 = false;
            _num1 = 0;
            _op = "";
          } else {
            _display = "0";
          }
        });
      case "ans":
        setState(() => _display = _ans);
      case "+" || "-" || "*" || "÷":
        _displayToOp(text);
      case "=":
        _calculate();
    }
  }

  Widget _buildButton(String text) {
    return ElevatedButton(
      onPressed: () => _onButtonPressed(text),
      child: Text(text, style: TextStyle(fontSize: 24)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "ans: $_ans",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                Text(
                  _op.isEmpty ? "" : "$_num1 $_op",
                  style: TextStyle(fontSize: 20, color: Colors.amber),
                ),
                Text(
                  _display,
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 48),
                ),
              ],
            ),
          ),
          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.end,
          children: [
          Row(
            children: [
              Expanded(child: _buildButton("7")),
              Expanded(child: _buildButton("8")),
              Expanded(child: _buildButton("9")),
              Expanded(child: _buildButton("÷")),
            ],
          ),
          Row(
            children: [
              Expanded(child: _buildButton("4")),
              Expanded(child: _buildButton("5")),
              Expanded(child: _buildButton("6")),
              Expanded(child: _buildButton("*")),
            ],
          ),
          Row(
            children: [
              Expanded(child: _buildButton("1")),
              Expanded(child: _buildButton("2")),
              Expanded(child: _buildButton("3")),
              Expanded(child: _buildButton("+")),
            ],
          ),
          Row(
            children: [
              Expanded(flex: 2, child: _buildButton("0")),
              Expanded(child: _buildButton(".")),
              Expanded(child: _buildButton("-")),
            ],
          ),
          Row(
            children: [
              Expanded(child: _buildButton("C")),
              Expanded(child: _buildButton("ans")),
              Expanded(child: _buildButton("=")),
            ],
          ),
          SizedBox(height: 16),
        ],
      )),
        ],
      ),
    );
  }
}
