import 'package:flutter/material.dart';
import 'package:food/features/RecipeDetails/presentation/widgets/IngredientList.dart';
import 'package:food/features/RecipeDetails/presentation/widgets/RecipeImage.dart';
import 'package:food/features/RecipeDetails/presentation/widgets/RecipeStats.dart';
import 'package:food/features/RecipeDetails/presentation/widgets/RecipeSteps.dart';
import 'package:food/features/home/data/models/RecipeModel.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final RecipeModel recipe; // ✅ استلام الموديل

  const RecipeDetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffedf2f5),
      appBar: AppBar(
        backgroundColor: const Color(0xffedf2f5),
        leading: const BackButton(),
        title: Text(recipe.name), // ✅ عرض اسم الوصفة
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            RecipeImage(imageUrl: recipe.image), 
            const SizedBox(height: 30),
            RecipeStats(
              servings: recipe.servings,
              calories: recipe.caloriesPerServing ,
              prepTime: recipe.cookTimeMinutes ,
            ),
            const SizedBox(height: 30),
            IngredientsList(ingredients: recipe.ingredients ?? []),
            const SizedBox(height: 30),
            RecipeSteps(instructions: recipe.instructions ?? []),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
