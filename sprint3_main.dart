import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pinyin Remember',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _savedName;
  final TextEditingController _nameController = TextEditingController();
  final List<Map<String, dynamic>> _items = [
    {'hanzi': '你', 'pinyin': 'nǐ', 'meaning': 'You'},
    {'hanzi': '好', 'pinyin': 'hǎo', 'meaning': 'Good'},
  ];
  final TextEditingController _h = TextEditingController();
  final TextEditingController _p = TextEditingController();
  final TextEditingController _m = TextEditingController();

  void _saveName() {
    final name = _nameController.text.trim();
    if (name.isNotEmpty) {
      setState(() => _savedName = name);
      _nameController.clear();
    }
  }

  void _addItem() {
    if (_h.text.isNotEmpty && _p.text.isNotEmpty && _m.text.isNotEmpty) {
      setState(() {
        _items.insert(0, {
          'hanzi': _h.text,
          'pinyin': _p.text,
          'meaning': _m.text,
        });
      });
      _h.clear();
      _p.clear();
      _m.clear();
      Navigator.pop(context);
    }
  }

  void _delItem(int i) {
    setState(() => _items.removeAt(i));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _h.dispose();
    _p.dispose();
    _m.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('💖 Pinyin Remember'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.pink.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '👤 Profile',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _savedName != null
                        ? '✅ Logged In: $_savedName'
                        : 'Enter your name below:',
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            hintText: 'Your name',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _saveName,
                        child: const Text('Save'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '📖 My Characters',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: () => _showDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _items.length,
              itemBuilder: (context, i) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text('${_items[i]['hanzi']} — ${_items[i]['pinyin']}'),
                  subtitle: Text(_items[i]['meaning']),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delItem(i),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog() {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Add Character'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _h,
              decoration: const InputDecoration(labelText: 'Hanzi'),
            ),
            TextField(
              controller: _p,
              decoration: const InputDecoration(labelText: 'Pinyin'),
            ),
            TextField(
              controller: _m,
              decoration: const InputDecoration(labelText: 'Meaning'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancel'),
          ),
          ElevatedButton(onPressed: _addItem, child: const Text('Add')),
        ],
      ),
    );
  }
}
