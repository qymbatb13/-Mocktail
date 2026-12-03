import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:flutter_application_1/calculator.dart';
import 'package:flutter_application_1/operation.dart';
import 'package:flutter_application_1/service/number_api_service.dart';

class OperationWidget extends StatefulWidget {
  final Operation operation;
  final Calculator calculator;

  const OperationWidget({
    super.key,
    required this.operation,
    required this.calculator,
  });

  @override
  State<OperationWidget> createState() => _OperationWidgetState();
}

class _OperationWidgetState extends State<OperationWidget> {
  late NumberApiService _numberApiService;

  final _topTextController = TextEditingController();
  final _bottomTextController = TextEditingController();

  String _operationResult = '';
  String numberInfo = '';

  @override
  void initState() {
    super.initState();
    _numberApiService = NumberApiService(client: http.Client());
    _topTextController.addListener(_getResult);
    _bottomTextController.addListener(_getResult);
  }

  @override
  void dispose() {
    _topTextController.dispose();
    _bottomTextController.dispose();
    _numberApiService.client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        widget.operation.descriptionOperation,
        style: const TextStyle(fontSize: 20),
      ),
      leading: widget.operation.iconOperation,
      subtitle: Column(
        children: [
          TextField(
            key: Key('textField_top_${widget.operation.descriptionOperation}'),
            controller: _topTextController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Enter 1st number'),
          ),
          TextField(
            key: Key(
              'textField_bottom_${widget.operation.descriptionOperation}',
            ),
            controller: _bottomTextController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Enter 2nd number'),
          ),
          const SizedBox(height: 20),
          Text(
            'Result: $_operationResult',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Divider(),
          Text(numberInfo, style: const TextStyle(fontSize: 20)),

          ElevatedButton(
            key: Key(
              'elevated_button_${widget.operation.descriptionOperation}',
            ),
            child: const Text('Get Number Info'),
            onPressed: () async {
              if (_operationResult.isNotEmpty) {
                try {
                  final value = await _numberApiService.getNumberFact(
                    double.parse(_operationResult).round(),
                  );
                  if (!mounted) return;
                  setState(() => numberInfo = value.text);
                } catch (_) {
                  if (!mounted) return;
                  setState(() => numberInfo = 'Unable to load number fact.');
                }
              }
            },
          ),
        ],
      ),
    );
  }

  void _getResult() {
    final top = double.tryParse(_topTextController.text);
    final bottom = double.tryParse(_bottomTextController.text);
    if (top == null || bottom == null) {
      setState(() => _operationResult = '');
      return;
    }

    try {
      final result = _calculate(top, bottom);
      setState(() => _operationResult = result.toString());
    } on ArgumentError {
      setState(() => _operationResult = '');
    }
  }

  double _calculate(double top, double bottom) {
    double result;
    switch (widget.operation) {
      case Operation.add:
        result = widget.calculator.add(top, bottom);
        break;
      case Operation.substract:
        result = widget.calculator.substract(top, bottom);
        break;
      case Operation.multiply:
        result = widget.calculator.multiply(top, bottom);
        break;
      case Operation.divide:
        result = widget.calculator.divide(top, bottom);
        break;
    }
    return result;
  }
}
