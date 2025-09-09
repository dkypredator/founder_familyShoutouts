import 'package:flutter/material.dart';

class Composer extends StatelessWidget {
  final TextEditingController textCtrl;
  final TextEditingController toCtrl;
  final VoidCallback onSend;
  final bool busy;

  const Composer({
    required this.textCtrl,
    required this.toCtrl,
    required this.onSend,
    required this.busy,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: textCtrl,
          maxLength: 200,
          decoration: const InputDecoration(
            labelText: 'Shoutout',
            hintText: 'e.g. Big ups to @raina for the investor deck!',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: toCtrl,
                decoration: const InputDecoration(
                  labelText: 'To (optional)',
                  hintText: 'username only (no @)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: busy ? null : onSend,
                icon: const Text('🥝', style: TextStyle(fontSize: 18)),
                label: Text(busy ? 'Posting...' : 'Post'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
