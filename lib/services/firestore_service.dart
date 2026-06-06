import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food.dart';

Future<void> addFood(Food food) async {
  await FirebaseFirestore.instance.collection('foods').add({
    'name': food.name,
    'type': food.type,
    'amount': food.amount,
  });
}