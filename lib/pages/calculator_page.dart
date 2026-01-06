import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/calculator_bloc.dart';
import '../bloc/calculator_event.dart';
import '../bloc/calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();

  int _getA() => int.tryParse(_aController.text) ?? 0;
  int _getB() => int.tryParse(_bController.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC Calculator')),
      body: Column(
        children: [
          // ===== TOMBOL OPERASI (ATAS) =====
          Row(
            children: [
              _button(context, '+', () => AddEvent(_getA(), _getB())),
              _button(context, '-', () => SubtractEvent(_getA(), _getB())),
            ],
          ),
          Row(
            children: [
              _button(context, '×', () => MultiplyEvent(_getA(), _getB())),
              _button(context, '÷', () => DivideEvent(_getA(), _getB())),
            ],
          ),

          // ===== INPUT =====
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _aController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Angka 1',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _bController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Angka 2',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== HASIL =====
          Expanded(
            child: Center(
              child: BlocBuilder<CalculatorBloc, CalculatorState>(
                builder: (context, state) {
                  return Text(
                    state.result.toString(),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
            ),
          ),

          // ===== RESET (PALING BAWAH) =====
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  onPressed: () {
                    _aController.clear();
                    _bController.clear();
                    context.read<CalculatorBloc>().add(ResetEvent());
                  },
                  child: const Text('RESET'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(
    BuildContext context,
    String text,
    CalculatorEvent Function() createEvent,
  ) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          context.read<CalculatorBloc>().add(createEvent());
        },
        child: Text(text),
      ),
    );
  }
}
