import 'package:flutter/material.dart';

class AllInputs extends StatefulWidget {
  const AllInputs({super.key});

  @override
  State<AllInputs> createState() => _AllInputsState();
}

class _AllInputsState extends State<AllInputs> {
  bool isChecked = false;
  bool isSwitched = false;
  double sliderValue = 20;

  final _formKey = GlobalKey<FormState>();

  List<String> options = ['Option 1', 'Option 2'];
  String selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Checkbox
            CheckboxListTile(
              title: const Text(
                'Accept Terms',
                style: TextStyle(color: Colors.black),
              ),
              value: isChecked,
              onChanged: (value) {
                setState(() {
                  isChecked = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            // TextFormField
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Enter something',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Field cannot be empty';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Validated')),
                        );
                      }
                    },
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Switch
            SwitchListTile(
              title: const Text(
                'Enable Notifications',
                style: TextStyle(color: Colors.black),
              ),
              value: isSwitched,
              onChanged: (value) {
                setState(() {
                  isSwitched = value;
                });
              },
            ),

            const SizedBox(height: 16),

            // Radio buttons
            RadioListTile(
              title: const Text(
                'Option 1',
                style: TextStyle(color: Colors.black),
              ),
              value: options[0],
              // ignore: deprecated_member_use
              groupValue: selectedOption,
              // ignore: deprecated_member_use
              onChanged: (value) {
                setState(() {
                  selectedOption = value.toString();
                });
              },
            ),
            RadioListTile(
              title: const Text(
                'Option 2',
                style: TextStyle(color: Colors.black),
              ),
              value: options[1],
              // ignore: deprecated_member_use
              groupValue: selectedOption,
              // ignore: deprecated_member_use
              onChanged: (value) {
                setState(() {
                  selectedOption = value.toString();
                });
              },
            ),
            const SizedBox(height: 16),

            // Slider
            Text(
              'Slider value: ${sliderValue.toInt()}',
              style: const TextStyle(color: Colors.black),
            ),
            Slider(
              value: sliderValue,
              min: 0,
              max: 100,
              onChanged: (value) {
                setState(() {
                  sliderValue = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Selectable text
            const SelectableText(
              'This is selectable text for practice',
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
