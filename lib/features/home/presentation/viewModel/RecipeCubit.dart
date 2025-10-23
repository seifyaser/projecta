import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food/core/network/api_Service.dart';
import 'package:food/features/home/data/models/RecipeModel.dart';
import 'package:food/features/home/presentation/viewModel/RecipeState.dart';

class RecipeCubit extends Cubit<RecipeState> {
  final RecipeService recipeService;

  RecipeCubit(this.recipeService) : super(RecipeInitial());

  Future<void> getRecipes() async {
    emit(RecipeLoading());
    try {
      final recipes = await recipeService.getAllRecipes();
      emit(RecipeSuccess(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }

    Future<void> searchRecipes(String query) async {
    if (query.isEmpty) return;
    emit(RecipeLoading());
    try {
      final data = await recipeService.searchRecipes(query);
      final List recipesJson = data['recipes'];
      final recipes = recipesJson.map((e) => RecipeModel.fromJson(e)).toList();
      emit(RecipeSuccess(recipes));
    } catch (e) {
      emit(RecipeError(e.toString()));
    }
  }
}
