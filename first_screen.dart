import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:qr_attendance/second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final nameCtr = TextEditingController();

  Future<void> addName() async {
    if (nameCtr.text.isEmpty) return;

    await FirebaseFirestore.instance.collection('quiz').add({
      'name': nameCtr.text.trim(),
    });
    nameCtr.clear();

    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => SecondScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(controller: nameCtr),
          ElevatedButton(onPressed: addName, child: Text("Go")),
        ],
      ),
    );
  }
}
