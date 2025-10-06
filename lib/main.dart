import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Note App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const NotePage(),
    );
  }
}

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final List<String> _notes = []; // เก็บโน้ตทั้งหมด
  final TextEditingController _controller = TextEditingController();

  // ฟังก์ชันเพิ่มโน้ต
  void _addNote() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _notes.add(_controller.text);
        _controller.clear();
      });
    }
  }

  // ฟังก์ชันแก้ไขโน้ต
  void _editNote(int index) {
    TextEditingController editController =
        TextEditingController(text: _notes[index]);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("แก้ไขโน้ต"),
          content: TextField(
            controller: editController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            maxLines: null,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // ปิด dialog
              },
              child: const Text("ยกเลิก"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink.shade200,
              ),
              onPressed: () {
                if (editController.text.isNotEmpty) {
                  setState(() {
                    _notes[index] = editController.text;
                  });
                  Navigator.pop(context); // ปิด dialog หลังบันทึก
                }
              },
              child: const Text("อัพเดต"),
            ),
          ],
        );
      },
    );
  }

  // ฟังก์ชันลบโน้ต พร้อมยืนยันก่อนลบ
  void _deleteNoteConfirm(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("ยืนยันการลบ"),
          content: const Text("คุณแน่ใจหรือไม่ว่าต้องการลบโน้ตนี้?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // ปิด dialog
              },
              child: const Text("ยกเลิก"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                setState(() {
                  _notes.removeAt(index);
                });
                Navigator.pop(context); // ปิด dialog หลังลบ
              },
              child: const Text("ลบ"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Note App"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent.shade100,
      ),
      backgroundColor: const Color(0xFFFFF0F5), // สีพื้นหลังชมพูพาสเทล
      body: Column(
        children: [
          // ช่องกรอกโน้ต
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "เขียนโน้ตของคุณ...",
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade200, // ปุ่มโทนชมพู
                  ),
                  onPressed: _addNote,
                  child: const Text("เพิ่ม"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // รายการโน้ต
          Expanded(
            child: _notes.isEmpty
                ? const Center(
                    child: Text(
                      "ยังไม่มีโน้ต ลองเพิ่มดูสิ!",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _notes.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: Colors.pink.shade50,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(_notes[index]),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _editNote(index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteNoteConfirm(index),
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
    );
  }
}
