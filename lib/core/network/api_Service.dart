// lib/services/api_service.dart
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:food/features/home/data/models/RecipeModel.dart';

class ApiService {
  final String _baseUrl = 'https://dummyjson.com/'; 
  final Dio _dio;

  ApiService(this._dio);

  ///GET
Future<Map<String, dynamic>> get({
  required String endPoint,
  Map<String, dynamic>? queryParameters,
}) async {
  try {
    final response = await _dio.get(
      '$_baseUrl$endPoint',
      queryParameters: queryParameters,
    );

    return response.data;
  } on DioException catch (e) {
    throw Exception('GET Error: ${e.message}');
  }
}


}

class RecipeService {
  final ApiService apiService;

  RecipeService(this.apiService);

  Future<List<RecipeModel>> getAllRecipes() async {
    final data = await apiService.get(endPoint: 'recipes');
    final List recipesJson = data['recipes'];
    log(recipesJson.toString());
    return recipesJson.map((e) => RecipeModel.fromJson(e)).toList();
    
  }

   Future<Map<String, dynamic>> searchRecipes(String query) async {
    final response = await apiService.get(endPoint: 'recipes/search', queryParameters: {
      'q': query,
    });
    return response;
  }
}

