import 'package:flutter/material.dart';

class CCBtiles extends StatefulWidget {
  const CCBtiles({super.key});

  @override
  State<CCBtiles> createState() => _CCBtilesState();
}

class _CCBtilesState extends State<CCBtiles> {
  bool tasks = false;
  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      fillColor: WidgetStatePropertyAll(Colors.transparent),
      controlAffinity: ListTileControlAffinity.leading,
      value: tasks,
      activeColor: Colors.blue,
      checkColor: Colors.blue,
      side: BorderSide(width: 2, color: Colors.blue),

      title: Text("Click this tile to get notified"),

      onChanged: (v) {
        setState(() {
          debugPrint(tasks.toString());
          tasks = v!;
        });
      },
    );
  }
}
