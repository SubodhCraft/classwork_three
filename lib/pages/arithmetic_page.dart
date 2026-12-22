import 'package:material_ui/material_ui.dart';

import '../models/arithmetic_model.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String result = '';

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  void calculate(String operator) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());
    final model = ArithmeticModel(first: first, second: second);
    final answer = model.calculate(operator);

    setState(() {
      if (answer == null) {
        result = 'Cannot divide by 0';
      } else {
        result = 'Result: $answer';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(title: const Text('Arithmetic'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidget(
                  controller: firstController,
                  labelText: 'Enter first number',
                  errorText: 'Please enter first number',
                ),
                const SizedBox(height: 12),
                MyTextFormFieldWidget(
                  controller: secondController,
                  labelText: 'Enter second number',
                  errorText: 'Please enter second number',
                ),
                const SizedBox(height: 12),
                MyButtonWidget(text: 'Add', onPressed: () => calculate('+')),
                const SizedBox(height: 8),
                MyButtonWidget(
                  text: 'Subtract',
                  onPressed: () => calculate('-'),
                ),
                const SizedBox(height: 8),
                MyButtonWidget(text: 'Divide', onPressed: () => calculate('/')),
                const SizedBox(height: 8),
                MyButtonWidget(
                  text: 'Multiply',
                  onPressed: () => calculate('*'),
                ),
                const SizedBox(height: 16),
                Text(
                  result,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
