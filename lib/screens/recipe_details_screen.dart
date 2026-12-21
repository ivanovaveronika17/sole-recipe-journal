import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_details.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailsScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<RecipeDetailsScreen> createState() =>
      _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final ApiService _apiService = ApiService();

  MealDetails? _meal;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final meal = await _apiService.getMealDetails(widget.mealId);

      if (!mounted) return;

      setState(() {
        _meal = meal;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Could not load this recipe.';
        _isLoading = false;
      });
    }
  }

  Future<void> _openYouTube(String url) async {
    final uri = Uri.tryParse(url);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the video.'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the video.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildContent(),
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

    if (_errorMessage != null || _meal == null) {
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
              _errorMessage ?? 'Recipe not found.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadDetails,
              child: const Text('Try again'),
            ),
          ],
        ),
      );
    }

    final meal = _meal!;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 310,
                    width: double.infinity,
                    child: Image.network(
                      meal.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 50,
                          ),
                        );
                      },
                    ),
                  ),

                  Positioned(
                    top: 12,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: AppColors.softIvory,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.primaryText,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${meal.category.toUpperCase()}  •  ${meal.area.toUpperCase()}',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.oliveGreen,
                        letterSpacing: 1.3,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      meal.name,
                      style: AppTextStyles.heading,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'A little inspiration for your next meal.',
                      style: AppTextStyles.body,
                    ),

                    const SizedBox(height: 30),

                    Text(
                      'Ingredients',
                      style: AppTextStyles.title,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${meal.ingredients.length} ingredients',
                      style: AppTextStyles.caption,
                    ),

                    const SizedBox(height: 16),

                    ...meal.ingredients.map(
                          (ingredient) => Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 9,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: AppColors.oliveGreen,
                                shape: BoxShape.circle,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Text(
                                ingredient.name,
                                style: AppTextStyles.body,
                              ),
                            ),

                            Text(
                              ingredient.measure,
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    Text(
                      'How to make it',
                      style: AppTextStyles.title,
                    ),

                    const SizedBox(height: 16),

                    Text(
                      meal.instructions,
                      style: AppTextStyles.body.copyWith(
                        height: 1.8,
                      ),
                    ),

                    const SizedBox(height: 28),

                    if (meal.youtubeUrl != null &&
                        meal.youtubeUrl!.isNotEmpty)
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _openYouTube(meal.youtubeUrl!),
                          icon: const Icon(
                            Icons.play_circle_outline,
                          ),
                          label: const Text(
                            'Watch video tutorial',
                          ),
                        ),
                      ),

                    const SizedBox(height: 35),

                    Center(
                      child: Text(
                        'MADE WITH LOVE BY SOLE',
                        style: AppTextStyles.caption.copyWith(
                          letterSpacing: 2,
                          color: AppColors.oliveGreen,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
