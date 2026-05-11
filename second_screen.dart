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

    await FirebaseFirestore.instance.collection('quiz').doc('name').set({
      'name': nameCtr.text.trim(),
    });
    nameCtr.clear();

    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => SecondScreen()));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // appBar = FirebaseFirestore.instance.collection('quiz').doc().id;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appBar)),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                TextField(controller: nameCtr),
                ElevatedButton(onPressed: addName, child: Text("Go")),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('quiz').snapshots(),
              builder: (_, snapshot) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (_, index) {
                      var itemName = snapshot.data!.docs[index];
                      appBar = itemName[index];
                      return ListTile(title: Text(itemName['name']));
                    },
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
