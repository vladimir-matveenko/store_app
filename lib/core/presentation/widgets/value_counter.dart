import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/text_fields/app_text_form_field.dart';

class ValueCounter extends StatefulWidget {
  const new({
    super.key,
    this.initialValue = 0,
    this.minValue = 0,
    this.fieldWidth = 60,
    this.onChanged,
  });

  final int initialValue;
  final int minValue;
  final double fieldWidth;
  final Function(int)? onChanged;

  @override
  State<ValueCounter> createState() => _ValueCounterState();
}

class _ValueCounterState extends State<ValueCounter> {
  final _controller = TextEditingController();
  late int counter;

  @override
  void initState() {
    super.initState();
    counter = widget.initialValue;
    _controller.text = counter.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      mainAxisSize: .min,
      spacing: 4.0,
      children: [
        IconButton(
          onPressed: () {
            if (counter > widget.minValue) {
              counter--;
              _controller.text = counter.toString();
              if (widget.onChanged != null) {
                widget.onChanged!(counter);
              }
            }
          },
          icon: const Icon(Icons.remove, size: 24.0),
        ),
        SizedBox(
          width: widget.fieldWidth,
          child: AppTextFormField(
            controller: _controller,
            keyboardType: .number,
            maxLines: 1,
            minLines: 1,
            textAlign: .center,
          ),
        ),
        IconButton(
          onPressed: () {
            counter++;
            _controller.text = counter.toString();
            if (widget.onChanged != null) {
              widget.onChanged!(counter);
            }
          },
          icon: const Icon(Icons.add, size: 24.0),
        ),
      ],
    );
  }
}
