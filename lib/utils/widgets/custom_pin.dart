import 'package:agent_flutter/utils/theme/app_dimensions.dart';
import 'package:flutter/material.dart';

class CustomPinField extends StatefulWidget {
  final int length;
  final void Function(String) onCompleted;
  final ValueNotifier<bool>? clearNotifier;
  final ValueNotifier<bool>? errorNotifier;

  const CustomPinField({
    super.key,
    this.length = 4,
    required this.onCompleted,
    this.clearNotifier,
    this.errorNotifier,
  });

  @override
  State<CustomPinField> createState() => _CustomPinFieldState();
}

class _CustomPinFieldState extends State<CustomPinField> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  bool _errorStates = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());

    widget.errorNotifier?.addListener(() {
      if (mounted) {
        setState(() {
          _errorStates = widget.errorNotifier!.value;
        });
      }
    });

    _errorStates = widget.errorNotifier?.value ?? false;

    widget.clearNotifier?.addListener(() {
      if (widget.clearNotifier?.value == true) {
        _clearFields();
        widget.clearNotifier?.value = false;
      }
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _clearFields() {
    for (final controller in _controllers) {
      controller.clear();
    }
    _focusNodes.first.requestFocus();
  }

  void _onChanged(String value, int index) {
    if (value.length == 1 && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    widget.onCompleted(_controllers.map((e) => e.text).join());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.padding_50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(widget.length, (index) {
          return SizedBox(
            width: context.padding_50,
            child: TextFormField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              decoration: InputDecoration(
                counterText: '',
                hintText: '0',
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: context.fontNormal,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(context.fontRadius_10),
                  borderSide: BorderSide(color: _errorStates ? Colors.red : Colors.grey, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(context.fontRadius_10),
                  borderSide: BorderSide(color: _errorStates ? Colors.red: Colors.blue, width: 1),
                ),
              ),
              onChanged: (value) => _onChanged(value, index),
            ),
          );
        }),
      ),
    );
  }
}