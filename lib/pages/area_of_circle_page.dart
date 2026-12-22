import 'package:material_ui/material_ui.dart';

import '../models/area_of_circle_model.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String result = '';

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  void calculate() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final radius = double.parse(radiusController.text.trim());
    final model = AreaOfCircleModel(radius: radius);

    setState(() {
      result = 'Result: ${model.calculate()}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(title: const Text('Area of Circle'), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              MyTextFormFieldWidget(
                controller: radiusController,
                labelText: 'Enter radius of the circle',
                errorText: 'Please enter radius',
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
    );
  }
}
