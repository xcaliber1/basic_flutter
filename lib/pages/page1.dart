import 'package:flutter/material.dart';
import 'package:basic/pages/showtext.dart';


class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  String myText = "Hello";
  final myController = TextEditingController();

  @override
  void dispose() {
    myController.dispose();
    super.dispose();
  }

  Future<void> _navigateToShowText() async {
    final text = myController.text.trim();

    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Text required')),
      );
      return;
    }
    setState(() {
      myText = text;
    });
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ShowText(data: text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ButtonStyle style = ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 20, color: Colors.red));

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: myController,
            decoration: const InputDecoration(labelText: 'Enter text here'),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _navigateToShowText(),
          ),
          SizedBox(height: 20.0,),
          ElevatedButton(style: style,
              onPressed: _navigateToShowText,
              child: const Text('Show Text')
          ),
          SizedBox(height: 50.0,),
          Text(
            myText,
            style: TextStyle(fontSize: 50),
          ),
        ],
      )
    );
  }
}
