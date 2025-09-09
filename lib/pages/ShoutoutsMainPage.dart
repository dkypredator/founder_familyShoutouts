import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:founder_familyshoutouts/utils/helpers.dart';
import 'package:founder_familyshoutouts/widgets/composer.dart';
import 'package:founder_familyshoutouts/widgets/reaction.dart';

class ShoutoutsMainPage extends StatefulWidget {
  const ShoutoutsMainPage({super.key});

  @override
  State<ShoutoutsMainPage> createState() => _ShoutoutsMainPageState();
}

class _ShoutoutsMainPageState extends State<ShoutoutsMainPage> {
  final TextEditingController shoutout = TextEditingController();
  final TextEditingController include = TextEditingController();
  bool _posting = false;

  final collection = FirebaseFirestore.instance.collection("shoutouts");

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? 'anon';
  String get _handle => "founder_${_uid.substring(0, 6)}";

  Future<void> _post() async {
    final text = shoutout.text.trim();
    final to = include.text.trim();
    if (text.isEmpty) return;

    setState(() => _posting = true);
    try {
      await collection.add({
        'text': text,
        'to': to.isEmpty ? null : to,
        'authorId': _uid,
        'authorHandle': _handle,
        'createdAt': FieldValue.serverTimestamp(),
        'color': randomPastelInt(),
        'reactions': {'🥝': 0},
      });
      shoutout.clear();
      include.clear();
    } finally {
      if (mounted) setState(() => _posting = false);
    }
  }

  Future<void> _react(
    DocumentReference<Map<String, dynamic>> ref,
    String emoji,
  ) {
    return ref.update({'reactions.$emoji': FieldValue.increment(1)});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Founder Family Shoutouts 🥝")),
      body: Column(
        children: [
          SizedBox(height: 17),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Composer(
              textCtrl: shoutout,
              toCtrl: include,
              onSend: _post,
              busy: _posting,
            ),
          ),
          const SizedBox(height: 11),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream:
                  collection
                      .orderBy("createdAt", descending: true)
                      .limit(50)
                      .snapshots(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snap.hasData || snap.data!.docs.isEmpty) {
                  return Center(
                    child: Text("Be the first to post a shoutout!!!!"),
                  );
                }
                final docs = snap.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (BuildContext context, int index) {
                    final d = docs[index];
                    final data = d.data();
                    return _ShoutoutTile(data: data, ref: d.reference);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ShoutoutTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final DocumentReference<Map<String, dynamic>> ref;
  const _ShoutoutTile({required this.data, required this.ref});

  @override
  Widget build(BuildContext context) {
    final colorInt = (data['color'] as num?)?.toInt() ?? 0xFFE7F0FE;
    final bg = Color(colorInt);
    final text = data['text'] ?? '';
    final to = data['to'] as String?;
    final handle = data['authorHandle'] ?? 'founder';
    final ts = (data['createdAt'] as Timestamp?)?.toDate();
    final reactions = Map<String, dynamic>.from(data['reactions'] ?? {});

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          title: Text(to == null ? text : '$text → @$to'),
          subtitle: Text(
            '@$handle • ${fmt(ts)}',
            style: const TextStyle(fontSize: 12),
          ),
          trailing: Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ReactionChip(
                label: '🥝 ${reactions['🥝'] ?? 0}',
                onTap:
                    () => ref.update({'reactions.🥝': FieldValue.increment(1)}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
