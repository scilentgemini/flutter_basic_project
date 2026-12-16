import 'package:material_ui/material_ui.dart';

enum Gender { male, female }

class InputWidgetsExample extends StatefulWidget {
  const InputWidgetsExample({super.key});

  @override
  State<InputWidgetsExample> createState() =>
      _InputWidgetsExampleState();
}

class _InputWidgetsExampleState
    extends State<InputWidgetsExample> {
  final nameController = TextEditingController();
  bool checked = false;
  Gender gender = Gender.male;
  final countries = [
    'Australia',
    'Bangladesh',
    'Canada',
    'Denmark',
    'Egypt',
    'France',
    'Japan',
    'Nepal',
    'Portugal',
    'Sweden',
  ];
  String? country;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Input Widgets'),
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                label: Text('Enter Your Name'),
                // hintText: 'Your Name',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                print(nameController.text);
              },
              child: Text('OK'),
            ),
            Row(
              children: [
                Checkbox(
                  value: checked,
                  onChanged: (value) {
                    setState(() {
                      checked = value!;
                    });
                  },
                ),
                Text('Learning Flutter?'),
              ],
            ),
            Row(
              children: [
                RadioGroup<Gender>(
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Radio<Gender>(
                            value: Gender.male,
                          ),
                          Text('Male'),
                        ],
                      ),
                      Row(
                        children: [
                          Radio<Gender>(
                            value: Gender.female,
                          ),
                          Text('Female'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            DropdownButton<String>(
              isExpanded: true,
              hint: Text('Select your country'),
              value: country,
              items: countries
                  .map(
                    (e) =>
                        DropdownMenuItem<String>(
                          value: e,
                          child: Text(e),
                        ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  country = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
