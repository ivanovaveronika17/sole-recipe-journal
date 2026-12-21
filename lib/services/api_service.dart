import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_details.dart';

class ApiService {
  static const String _baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> getCategories() async {
    final url = Uri.parse('$_baseUrl/categories.php');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> categoriesJson =
          data['categories'] ?? [];

      return categoriesJson
          .map((json) => Category.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<Meal>> getMealsByCategory(
      String categoryName,
      ) async {
    final url = Uri.parse(
      '$_baseUrl/filter.php?c=${Uri.encodeComponent(categoryName)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> mealsJson =
          data['meals'] ?? [];

      return mealsJson
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  Future<List<Meal>> searchMeals(
      String query,
      String categoryName,
      ) async {
    final url = Uri.parse(
      '$_baseUrl/search.php?s=${Uri.encodeComponent(query)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> mealsJson =
          data['meals'] ?? [];

      final meals = mealsJson
          .map((json) => Meal.fromJson(json))
          .where((meal) =>
      meal.category?.toLowerCase() ==
          categoryName.toLowerCase())
          .toList();

      return meals;
    } else {
      throw Exception('Failed to search meals');
    }
  }

  Future<MealDetails> getMealDetails(String mealId) async {
    final url = Uri.parse(
      '$_baseUrl/lookup.php?i=$mealId',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> mealsJson =
          data['meals'] ?? [];

      if (mealsJson.isEmpty) {
        throw Exception('Recipe not found');
      }

      return MealDetails.fromJson(mealsJson.first);
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  Future<MealDetails> getRandomMeal() async {
    final url = Uri.parse('$_baseUrl/random.php');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      final List<dynamic> mealsJson =
          data['meals'] ?? [];

      if (mealsJson.isEmpty) {
        throw Exception('Random recipe not found');
      }

      return MealDetails.fromJson(mealsJson.first);
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}
