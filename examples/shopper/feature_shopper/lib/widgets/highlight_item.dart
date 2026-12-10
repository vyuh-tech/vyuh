import 'package:flutter/material.dart';

class HighlightItem extends StatelessWidget {
  final String text;

  const HighlightItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}
