import 'package:flutter/material.dart';
import 'helpers/database_helper.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'SQLite Lab', home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final dbHelper = DatabaseHelper.instance;
  List<Map<String, dynamic>> _allNotes = [];

  @override
  void initState() {
    super.initState();
    _refreshNotes(); // เรียกใช้เมื่อ state เริ่มต้น
  }

  void _refreshNotes() async {
    final data = await dbHelper.queryAllRows();
    setState(() {
      // ใช้ setState เพื่ออัปเดต UI
      _allNotes = data;
    });
  }

  void _update(int id) async {
    // ข้อมูลใหม่ที่จะนำไปอัปเดต
    Map<String, dynamic> row = {
      'id': id,
      'title': 'Updated Title',
      'content': 'This content has been updated.',
    };
    final rowsAffected = await dbHelper.update(row);
    print('Updated $rowsAffected row(s)');
    _refreshNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SQLite C.R.U.D. Lab')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ... (ส่วนของ TextField และปุ่ม Insert) ...
            const SizedBox(height: 20),
            // ใช้ Expanded เพื่อให้ ListView ใช้พื้นที่ที่เหลือทั้งหมด
            Expanded(
              child: ListView.builder(
                itemCount: _allNotes.length,
                itemBuilder: (context, index) {
                  final note = _allNotes[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text(note['title']),
                      subtitle: Text(note['content']),
                      trailing: Row(
                        mainAxisSize:
                            MainAxisSize.min, // ทำให้ Row ใช้พื้นที่น้อยที่สุด
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _update(note['id']),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
