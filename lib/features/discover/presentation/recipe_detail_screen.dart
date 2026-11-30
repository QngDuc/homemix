import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/widgets/feature_state.dart';
import '../../../core/widgets/home_mix_design.dart';
import '../../../domain/entities/drink_recipe.dart';
import '../providers/discover_providers.dart';
import '../../journal/widgets/favorite_recipe_button.dart';
import '../widgets/drink_artwork.dart';

class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({required this.recipeId, super.key});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = ref.watch(recipesProvider);

    return HomeMixTypography(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: recipes.when(
            loading: () =>
                const FeatureLoadingState(message: 'Đang mở công thức...'),
            error: (error, stackTrace) => FeatureErrorState(
              message: 'Chưa thể mở công thức này.',
              onRetry: () => ref.invalidate(recipesProvider),
            ),
            data: (items) {
              final recipe = items
                  .where((item) => item.id == recipeId)
                  .firstOrNull;
              if (recipe == null) {
                return const FeatureEmptyState(
                  title: 'Không tìm thấy công thức',
                  message: 'Công thức này có thể đã được cập nhật.',
                );
              }
              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 393),
                        child: _RecipeHero(recipe: recipe),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 393),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _RecipeFacts(recipe: recipe),
                              const SizedBox(height: 30),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Nguyên liệu',
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.navy,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${recipe.ingredients.length} món cần có',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.designMuted,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final tileWidth =
                                      (constraints.maxWidth - 32) / 3;
                                  return Wrap(
                                    spacing: 16,
                                    runSpacing: 4,
                                    children: [
                                      for (final ingredient
                                          in recipe.ingredients)
                                        SizedBox(
                                          width: tileWidth,
                                          height:
                                              96.0 +
                                              (MediaQuery.textScalerOf(context)
                                                              .scale(12) -
                                                          12)
                                                      .clamp(0.0, 48.0) *
                                                  3,
                                          child: _RecipeIngredientTile(
                                            name: ingredient.name,
                                            amount: ingredient.formattedAmount,
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Cách pha',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 12),
                              for (
                                var index = 0;
                                index < recipe.steps.length;
                                index++
                              ) ...[
                                _StepTile(
                                  number: index + 1,
                                  description: recipe.steps[index],
                                ),
                                const SizedBox(height: 10),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: 24),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 393),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HomeMixPrimaryButton(
                      key: const ValueKey('discover-practice-button'),
                      label: 'Bắt đầu pha',
                      onPressed: () => context.go('/practice/recipe/$recipeId'),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Vài bước đơn giản. Một ly mát lành.',
                      style: TextStyle(
                        color: AppColors.designMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RecipeHero extends StatelessWidget {
  const _RecipeHero({required this.recipe});

  final DrinkRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      child: ColoredBox(
        color: AppColors.cream,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 12),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Quay lại',
                    onPressed: () => context.pop(),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white,
                      minimumSize: const Size.square(40),
                      maximumSize: const Size.square(40),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.zero,
                    ),
                    icon: const HomeMixAssetIcon('back'),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        recipe.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.navy,
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  FavoriteRecipeButton(
                    recipeId: recipe.id,
                    backgroundColor: AppColors.white,
                    useDesignIcon: true,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 265),
                child: Text(
                  recipe.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.designMuted,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 241),
                child: AspectRatio(
                  aspectRatio: 241 / 232,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      DrinkArtwork(
                        style: recipe.artwork,
                        backgroundColor: AppColors.cream,
                      ),
                      if (recipe.category == DrinkCategory.mocktail)
                        const Align(
                          alignment: Alignment.bottomCenter,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Color(0xFFEDF3DF),
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 4,
                              ),
                              child: Text(
                                '100% không cồn',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF4B6F20),
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecipeFacts extends StatelessWidget {
  const _RecipeFacts({required this.recipe});

  final DrinkRecipe recipe;

  @override
  Widget build(BuildContext context) {
    final facts = [
      ('${recipe.minutes} phút', 'Chuẩn bị'),
      (recipe.difficulty, 'Độ khó'),
      (
        recipe.category == DrinkCategory.mocktail
            ? 'Thanh mát'
            : recipe.category.label,
        'Nhóm',
      ),
      ('${recipe.servings}', 'Khẩu phần'),
    ];

    return Row(
      children: [
        for (final (value, label) in facts)
          Expanded(
            child: Column(
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.designMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _RecipeIngredientTile extends StatelessWidget {
  const _RecipeIngredientTile({required this.name, required this.amount});

  final String name;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final normalized = name.toLowerCase();
    final imagePath = normalized.contains('nước cốt chanh')
        ? 'assets/images/figma/ingredient_lemon_juice.png'
        : normalized.contains('bạc hà')
        ? 'assets/images/figma/ingredient_mint.png'
        : normalized.contains('chanh')
        ? 'assets/images/figma/ingredient_lemon.png'
        : normalized.contains('soda')
        ? 'assets/images/figma/ingredient_soda.png'
        : normalized.contains('đá')
        ? 'assets/images/figma/ingredient_ice.png'
        : normalized.contains('đường')
        ? 'assets/images/figma/ingredient_sugar.png'
        : null;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: 48,
            height: 48,
            child: imagePath == null
                ? ColoredBox(
                    color: AppColors.cream,
                    child: const Icon(
                      Icons.local_cafe_rounded,
                      color: AppColors.green,
                    ),
                  )
                : Image.asset(imagePath, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          amount,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFA94A60),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: AppColors.navy, fontSize: 12),
        ),
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.number, required this.description});

  final int number;
  final String description;

  @override
  Widget build(BuildContext context) {
    return _DetailCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.pastelPink,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$number',
              style: const TextStyle(
                color: AppColors.coral,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(height: 1.45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
