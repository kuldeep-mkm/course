import 'package:flutter/material.dart';


class MCQWidget extends StatefulWidget {
  final String question;
  final List<String> options;
  final int correctIndex;
  MCQWidget({required this.question, required this.options, required this.correctIndex});


  @override
  _MCQWidgetState createState() => _MCQWidgetState();
}


class _MCQWidgetState extends State<MCQWidget> {
  int? _selected;
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.question, style: TextStyle(fontWeight: FontWeight.bold)),
      ...List.generate(widget.options.length, (i) => ListTile(
        title: Text(widget.options[i]),
        leading: Radio<int>(value: i, groupValue: _selected, onChanged: (v) => setState(() => _selected = v)),
      )),
      ElevatedButton(onPressed: _selected == null ? null : () {
        final correct = _selected == widget.correctIndex;
        showDialog(context: context, builder: (_) => AlertDialog(title: Text(correct ? 'Correct' : 'Incorrect'), content: Text(correct ? 'Well done' : 'Try again')));
      }, child: Text('Submit'))
    ]);
  }
}