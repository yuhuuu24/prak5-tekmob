import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = "";
  String hasil = "0";

  bool isOperator(String x) =>
      x == "+" || x == "-" || x == "×" || x == "÷";

  void tekan(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        hasil = "0";
        return;
      }

      if (value == "⌫") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
        return;
      }

      if (value == "=") {
        hitung();
        return;
      }

      if (value == "×") {
        input += "*";
        return;
      }

      if (value == "÷") {
        input += "/";
        return;
      }

      input += value;
    });
  }

  void hitung() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(input);
      ContextModel cm = ContextModel();

      double result = exp.evaluate(EvaluationType.REAL, cm);

      setState(() {
        hasil = result.toString();
      });
    } catch (e) {
      setState(() {
        hasil = "Error";
      });
    }
  }

  Widget btn(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: GestureDetector(
          onTap: () => tekan(text),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: text == "="
                  ? const Color(0xff8D6E63)
                  : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                text,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: text == "="
                      ? Colors.white
                      : const Color(0xff8D6E63),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget row(List<String> items) {
    return Expanded(
      child: Row(
        children: items.map((e) => btn(e)).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // DISPLAY (DIBATASI BIAR TIDAK OVERFLOW)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: const Color(0xff8D6E63),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    input,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    hasil,
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // BUTTON AREA (FULL FLEX)
            Expanded(
              child: Container(
                color: const Color(0xffFFF8E7),
                child: Column(
                  children: [
                    row(["AC", "⌫", "÷", "×"]),
                    row(["7", "8", "9", "-"]),
                    row(["4", "5", "6", "+"]),
                    row(["1", "2", "3", "="]),
                    row(["0", ".", "(", ")"]),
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