import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A text field and a slider that stay in sync. The text is the source of
/// truth (it is what gets validated); the slider is a convenient way to set it.
class LoanSliderField extends StatefulWidget {
  final String label;
  final String value;
  final String? error;
  final String? prefix;
  final String? suffix;
  final double min;
  final double max;
  final int divisions;
  final bool decimal;
  final String minLabel;
  final String maxLabel;
  final String Function(double) format;
  final ValueChanged<String> onChanged;

  const LoanSliderField({
    super.key,
    required this.label,
    required this.value,
    required this.error,
    required this.min,
    required this.max,
    required this.divisions,
    required this.minLabel,
    required this.maxLabel,
    required this.format,
    required this.onChanged,
    this.prefix,
    this.suffix,
    this.decimal = true,
  });

  @override
  State<LoanSliderField> createState() => _LoanSliderFieldState();
}

class _LoanSliderFieldState extends State<LoanSliderField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(covariant LoanSliderField old) {
    super.didUpdateWidget(old);
    // Push slider / default changes into the text box, but never fight the
    // user's own typing (in that case the numbers already match).
    final fromState = double.tryParse(widget.value);
    final fromField = double.tryParse(_controller.text);
    if (widget.value != _controller.text && fromState != fromField) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sliderValue =
        (double.tryParse(widget.value) ?? widget.min).clamp(widget.min, widget.max).toDouble();
    const labelStyle = TextStyle(fontSize: 12, color: Color(0xFF8A8FA8));

    OutlineInputBorder border(Color c, [double w = 0]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: w == 0 ? BorderSide.none : BorderSide(color: c, width: w),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          keyboardType: widget.decimal
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.number,
          inputFormatters: [
            widget.decimal
                ? FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))
                : FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            prefixText: widget.prefix,
            suffixText: widget.suffix,
            errorText: widget.error,
            filled: true,
            fillColor: const Color(0xFFF3F4FF),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: border(Colors.transparent),
            enabledBorder: border(Colors.transparent),
            focusedBorder: border(scheme.primary, 2),
            errorBorder: border(scheme.error, 1.5),
            focusedErrorBorder: border(scheme.error, 2),
          ),
          onChanged: widget.onChanged,
        ),
        Slider(
          value: sliderValue,
          min: widget.min,
          max: widget.max,
          divisions: widget.divisions,
          onChanged: (v) => widget.onChanged(widget.format(v)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.minLabel, style: labelStyle),
              Text(widget.maxLabel, style: labelStyle),
            ],
          ),
        ),
      ],
    );
  }
}
