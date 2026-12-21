import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'meals_screen.dart';
import 'recipe_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController =
  TextEditingController();

  List<Category> _categories = [];
  bool _isLoading = true;
  bool _isLoadingRandom = false;
  String? _errorMessage;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final categories = await _apiService.getCategories();

      if (!mounted) return;

      setState(() {
        _categories = categories;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _openRandomRecipe() async {
    setState(() {
      _isLoadingRandom = true;
    });

    try {
      final meal = await _apiService.getRandomMeal();

      if (!mounted) return;

      setState(() {
        _isLoadingRandom = false;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RecipeDetailsScreen(
            mealId: meal.id,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoadingRandom = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not load a recipe. Please try again.'),
        ),
      );
    }
  }

  List<Category> get _filteredCategories {
    return _categories.where((category) {
      return category.name
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
    }).toList();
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
        automaticallyImplyLeading: false,
        title: Text(
          'SOLE',
          style: AppTextStyles.title.copyWith(
            letterSpacing: 3,
            color: AppColors.oliveGreen,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // INTRODUCTION
              Text(
                'A table full of',
                style: AppTextStyles.heading,
              ),

              Text(
                'little pleasures.',
                style: AppTextStyles.headingItalic,
              ),

              const SizedBox(height: 12),

              Text(
                'YOUR FAVORITE RECIPE JOURNAL',
                style: AppTextStyles.caption.copyWith(
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Discover recipes, explore new flavours and find inspiration for every table.',
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 22),

              // CHEF'S CHOICE BANNER
              _buildChefChoiceBanner(),

              const SizedBox(height: 18),

              // SEARCH BAR
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search categories...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.oliveGreen,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();

                      setState(() {
                        _searchQuery = '';
                      });
                    },
                  )
                      : null,
                ),
              ),

              const SizedBox(height: 26),

              // CATEGORY SECTION HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Explore categories',
                    style: AppTextStyles.title,
                  ),
                  Text(
                    '${_filteredCategories.length} categories',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // CATEGORIES
              _buildContent(),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // CHEF'S CHOICE BANNER
  Widget _buildChefChoiceBanner() {
    return Material(
      color: AppColors.oliveGreen,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _isLoadingRandom ? null : _openRandomRecipe,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 17,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: AppColors.naturalLinen,
                          size: 14,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          "TODAY'S SPECIAL",
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.naturalLinen,
                            letterSpacing: 1.6,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    Text(
                      "Chef's Choice",
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.softIvory,
                        fontSize: 27,
                      ),
                    ),

                    Text(
                      'of the day.',
                      style: AppTextStyles.headingItalic.copyWith(
                        color: AppColors.naturalLinen,
                        fontSize: 23,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "A little inspiration for today's table.",
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.softIvory,
                        letterSpacing: 0,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              Container(
                width: 43,
                height: 43,
                decoration: const BoxDecoration(
                  color: AppColors.softIvory,
                  shape: BoxShape.circle,
                ),
                child: _isLoadingRandom
                    ? const Padding(
                  padding: EdgeInsets.all(11),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.oliveGreen,
                  ),
                )
                    : const Icon(
                  Icons.arrow_outward,
                  color: AppColors.oliveGreen,
                  size: 21,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CATEGORY CONTENT
  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(
            color: AppColors.oliveGreen,
          ),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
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
                onPressed: _loadCategories,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }

    final categories = _filteredCategories;

    if (categories.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Text(
            'No categories found.',
            style: AppTextStyles.subtitle,
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: categories.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 18,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];

        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealsScreen(
                    category: category,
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
                      category.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.subtitle,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        category.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption.copyWith(
                          letterSpacing: 0,
                          fontSize: 10,
                        ),
                      ),
                    ],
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
