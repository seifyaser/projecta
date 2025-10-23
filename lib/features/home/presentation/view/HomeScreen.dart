import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food/features/RecipeDetails/presentation/screens/RecipeDetails.dart';
import 'package:food/features/home/presentation/viewModel/RecipeCubit.dart';
import 'package:food/features/home/presentation/viewModel/RecipeState.dart';
import 'package:food/features/home/presentation/widgets/Categoryitem.dart';
import 'package:food/features/home/presentation/widgets/CustomTextField.dart';
import 'package:food/features/home/presentation/widgets/QuickEasyRow.dart';
import 'package:food/features/home/presentation/widgets/RecipeCard.dart';
import 'package:food/features/home/presentation/widgets/TextHeader.dart';
import 'package:food/features/home/presentation/widgets/bannerSection.dart';

class RecipeHomeScreen extends StatelessWidget {
  const RecipeHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffedf2f5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Textheader(),
              const SizedBox(height: 25),

              
              CustomTextField(
                onSearchChanged: (query) {
                  context.read<RecipeCubit>().searchRecipes(query);
                },
              ),
              const SizedBox(height: 25),

              Bannersection(),
              const SizedBox(height: 25),

              const Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              SizedBox(
                height: 40,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    Categoryitem(label: "All", selected: true),
                    Categoryitem(label: 'Breakfast', selected: false),
                    Categoryitem(label: "Lunch", selected: false),
                    Categoryitem(label: "Dinner", selected: false),
                    Categoryitem(label: "Snacks", selected: false),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              QuickeasyRow(),
              const SizedBox(height: 15),

              BlocBuilder<RecipeCubit, RecipeState>(
                builder: (context, state) {
                  if (state is RecipeLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is RecipeSuccess) {
                    final recipes = state.recipes;

                    return SizedBox(
                      height: 320,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recipes.length,
                        itemBuilder: (context, index) {
                          final recipe = recipes[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      RecipeDetailsScreen(recipe: recipe),
                                ),
                              );
                            },
                            child: RecipeCard(
                              image: recipe.image,
                              title: recipe.name,
                              calories: "${recipe.caloriesPerServing} Cal",
                              time:
                                  "${recipe.prepTimeMinutes + recipe.cookTimeMinutes} Min",
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is RecipeError) {
                    return Center(child: Text("❌ Error: ${state.message}"));
                  } else {
                    return const Center(child: Text("No Recipes Found"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
