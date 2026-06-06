import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FoodAddScreen extends StatefulWidget {

  final String type;

  const FoodAddScreen({
    super.key,
    required this.type,
  });

  @override
  State<FoodAddScreen> createState() => _FoodAddScreenState();
}

class _FoodAddScreenState extends State<FoodAddScreen> {

  final foodController = TextEditingController();

  Future<void> saveFood() async {

    try {

      final uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('foods')
          .add({

        'name': foodController.text.trim(),
        'type': widget.type,
        'createdAt': Timestamp.now(),

      });

      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("저장 오류: $e"),
        ),
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("${widget.type} 음식 추가"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: foodController,
              decoration: const InputDecoration(
                labelText: "음식 이름",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: saveFood,
                child: const Text("저장"),
              ),
            )

          ],
        ),
      ),
    );
  }
}