import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'recipe_details_screen.dart';

class MealsScreen extends StatefulWidget {
  final Category category;

  const MealsScreen({
    super.key,
    required this.category,
  });

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController =
  TextEditingController();

  List<Meal> _meals = [];
  bool _isLoading = true;
  String? _errorMessage;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final meals = await _apiService.getMealsByCategory(
        widget.category.name,
      );

      if (!mounted) return;

      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage =
        'Something went wrong. Please try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _searchMeals(String query) async {
    setState(() {
      _searchQuery = query;
      _errorMessage = null;
    });

    if (query.trim().isEmpty) {
      await _loadMeals();
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final results = await _apiService.searchMeals(
        query.trim(),
        widget.category.name,
      );

      if (!mounted) return;

      setState(() {
        _meals = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage =
        'Could not search recipes. Please try again.';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category.name,
          style: AppTextStyles.title,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              Text(
                'Explore recipes',
                style: AppTextStyles.heading,
              ),

              const SizedBox(height: 6),

              Text(
                'Find something delicious to make today.',
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 22),

              TextField(
                controller: _searchController,
                onChanged: _searchMeals,
                decoration: InputDecoration(
                  hintText: 'Search recipes...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.oliveGreen,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      _searchMeals('');
                    },
                  )
                      : null,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.category.name,
                    style: AppTextStyles.title,
                  ),
                  Text(
                    '${_meals.length} recipes',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Expanded(
                child: _buildContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.oliveGreen,
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 45,
              color: AppColors.earthBrown,
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _searchQuery.isEmpty
                  ? _loadMeals
                  : () => _searchMeals(_searchQuery),
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }

    if (_meals.isEmpty) {
      return Center(
        child: Text(
          'No recipes found.',
          style: AppTextStyles.subtitle,
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: _meals.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 18,
        childAspectRatio: 0.76,
      ),
      itemBuilder: (context, index) {
        final meal = _meals[index];

        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailsScreen(
                    mealId: meal.id,
                  ),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    child: Image.network(
                      meal.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 40,
                            color: AppColors.sage,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    meal.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subtitle,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
