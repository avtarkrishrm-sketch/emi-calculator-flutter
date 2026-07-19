import 'package:emi_calculator/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class InputCard extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final ValueChanged<double> onChanged;
  final ValueChanged<String> onTextChanged;
  final double value;
  final double min;
  final double max;
  final String? prefixText;
  final String? suffixText;
  final String? errorText;

  final FocusNode focusNode;
  final VoidCallback onEditingComplete;

  const InputCard({
    super.key,
    required this.title,
    required this.controller,
    required this.onChanged,
    required this.onTextChanged,
    required this.value,
    required this.min,
    required this.max,
    required this.prefixText,
    required this.suffixText,

    required this.focusNode,
    required this.onEditingComplete,

    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Card(
        elevation: 6,
        shadowColor: Colors.black26,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
        ),

        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
              ),

              const SizedBox(height: AppSizes.gap),
              TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                //onSubmitted: onTextChanged,
                focusNode: focusNode,
                onChanged: onTextChanged,
                onEditingComplete: onEditingComplete,

                decoration: InputDecoration(
                  prefixText: prefixText,
                  suffixText: suffixText,
                  errorText: errorText,
                  isDense: true,

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),

                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radius),
                    borderSide: BorderSide.none,
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radius),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),

              const SizedBox(height: AppSizes.gap),

              Slider(value: value, min: min, max: max, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}
