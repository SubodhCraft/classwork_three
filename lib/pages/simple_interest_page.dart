import 'package:material_ui/material_ui.dart';

import '../models/simple_interest_model.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String result = '';

  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }

  void calculate() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final principal = double.parse(principalController.text.trim());
    final time = double.parse(timeController.text.trim());
    final rate = double.parse(rateController.text.trim());
    final model = SimpleInterestModel(
      principal: principal,
      time: time,
      rate: rate,
    );

    setState(() {
      result = 'Result: ${model.calculate()}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(title: const Text('Simple Interest'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextFormFieldWidget(
                  controller: principalController,
                  labelText: 'Enter principal',
                  errorText: 'Please enter principal',
                ),
                const SizedBox(height: 12),
                MyTextFormFieldWidget(
                  controller: timeController,
                  labelText: 'Enter time (in years)',
                  errorText: 'Please enter time',
                ),
                const SizedBox(height: 12),
                MyTextFormFieldWidget(
                  controller: rateController,
                  labelText: 'Enter rate',
                  errorText: 'Please enter rate',
                ),
                const SizedBox(height: 12),
                MyButtonWidget(text: 'Calculate', onPressed: calculate),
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
