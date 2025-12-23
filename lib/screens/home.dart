import 'package:flutter/material.dart';
import 'package:notes/services/sharedPref.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  final Function(Brightness) changeTheme;

  MyHomePage({required this.title, required this.changeTheme});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _controller = TextEditingController();
  List<String> _notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  void _loadNotes() async {
    _notes = await getNotesFromSharedPref();
    setState(() {});
  }

  void _saveNote() async {
    String text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Введите текст!'), backgroundColor: Colors.redAccent),
      );
      return;
    }
    _notes.add(text);
    await saveNotesToSharedPref(_notes);
    _controller.clear();
    setState(() {});
  }

  void _deleteNote(int index) async {
    _notes.removeAt(index);
    await saveNotesToSharedPref(_notes);
    setState(() {});
  }

  void _toggleTheme() async {
    String currentTheme = await getThemeFromSharedPref();
    if (currentTheme == 'light') {
      await saveThemeToSharedPref('dark');
      widget.changeTheme(Brightness.dark);
    } else {
      await saveThemeToSharedPref('light');
      widget.changeTheme(Brightness.light);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: _toggleTheme,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Введите заметку',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Theme.of(context).scaffoldBackgroundColor == Colors.grey[100]
                    ? Colors.white
                    : Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveNote,
                icon: Icon(Icons.save),
                label: Text('Сохранить заметку'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: _notes.isEmpty
                  ? Center(child: Text('Нет заметок'))
                  : ListView.separated(
                      itemCount: _notes.length,
                      separatorBuilder: (_, __) => SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).scaffoldBackgroundColor == Colors.grey[100]
                                ? Colors.white
                                : Colors.grey[800],
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListTile(
                            title: Text(_notes[index]),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.redAccent),
                              onPressed: () => _deleteNote(index),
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
