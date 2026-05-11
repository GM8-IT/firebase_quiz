import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  var appBar = "";
  final nameCtr = TextEditingController();

  Future<void> addName() async {
    if (nameCtr.text.isEmpty) return;

    await FirebaseFirestore.instance.collection('quiz').add({
      'name': nameCtr.text.trim(),
    });
    nameCtr.clear();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz Results")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(controller: nameCtr),
                ElevatedButton(onPressed: addName, child: const Text("Go")),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('quiz').snapshots(),
              builder: (_, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (_, index) {
                    var doc = snapshot.data!.docs[index];
                    return ListTile(
                      title: Text(doc['name'] ?? 'No name'),
                      subtitle: Text(doc.id),
                    );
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
