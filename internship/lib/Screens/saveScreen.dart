import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SaveScreen extends StatefulWidget {
  @override
  _SaveScreenState createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  final _controller = TextEditingController();
  final _storage = const FlutterSecureStorage();
  final String _key = 'secure_text';

  @override
  void initState() {
    super.initState();
    _loadText();
  }

  Future<void> _saveText() async {
    await _storage.write(key: _key, value: _controller.text);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Text securely saved!')));
  }

  Future<void> _loadText() async {
    final value = await _storage.read(key: _key);
    setState(() {
      _controller.text = value ?? '';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text loaded from secure storage!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Secure Storage'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter text to save securely...',
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _saveText, child: const Text('Save')),
                ElevatedButton(onPressed: _loadText, child: const Text('Load')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
