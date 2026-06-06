import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'services/gemini_service.dart';

class RecipePage extends StatefulWidget {
  final bool isDiet;

  const RecipePage({
    super.key,
    required this.isDiet,
  });

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  Map<String, dynamic>? recipeData;
  bool isLoading = false;

  Future<void> loadRecipe() async {
    setState(() {
      isLoading = true;
    });

    try {
      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      final foodsSnapshot =
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('foods')
          .get();

      final ingredients = foodsSnapshot.docs
          .map((doc) => doc['name'].toString())
          .join(', ');

      final result = await GeminiService.getRecipe(
        ingredients: ingredients,
        isDiet: widget.isDiet,
      );

      setState(() {
        recipeData = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        recipeData = {
          "recipe": "오류 발생: $e",
          "calories": "-",
          "protein": "-",
          "carbs": "-",
          "fat": "-"
        };
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isDiet
              ? "다이어트 레시피"
              : "일반식 레시피",
        ),
      ),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : recipeData == null
            ? const Text("레시피 없음")
            : SingleChildScrollView(
          padding:
          const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                recipeData!['recipe']
                    .toString(),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              Text(
                "칼로리: ${recipeData!['calories']} kcal",
              ),

              Text(
                "단백질: ${recipeData!['protein']} g",
              ),

              Text(
                "탄수화물: ${recipeData!['carbs']} g",
              ),

              Text(
                "지방: ${recipeData!['fat']} g",
              ),

              const SizedBox(
                height: 20,
              ),

              ElevatedButton(
                onPressed: loadRecipe,
                child: const Text(
                  "다시 추천받기",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}