import 'package:material_ui/material_ui.dart';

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
                Text('Learning Flutter?')
              ],
            ),
          ],
        ),
      ),
    );
  }
}
