import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:food/core/network/api_Service.dart';
import 'package:food/features/home/presentation/view/HomeScreen.dart';
import 'package:food/features/home/presentation/viewModel/RecipeCubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RecipeCubit(RecipeService(ApiService(Dio())))..getRecipes(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const RecipeHomeScreen(),
      ),
    );
  }
}
