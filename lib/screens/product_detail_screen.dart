import 'package:flutter/material.dart';

import '../services/product_item.dart';
import '../widgets/detail_section.dart';
import '../widgets/product_card.dart';

class SushiDetailScreen extends StatelessWidget {
  final SushiItem item;
  final List<SushiItem> relatedItems;

  const SushiDetailScreen({
    super.key,
    required this.item,
    required this.relatedItems,
  });

  int _gridCount(double width) {
    if (width >= 1280) {
      return 4;
    }
    if (width >= 900) {
      return 3;
    }
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final karinaTheme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EE),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final karinaSidePadding = constraints.maxWidth >= 900 ? 32.0 : 16.0;
          final karinaMaxWidth = constraints.maxWidth >= 1200 ? 1100.0 : 900.0;
          final karinaColumns = _gridCount(constraints.maxWidth);

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 320,
                backgroundColor: item.accentColor,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    item.name,
                    style: const TextStyle(
                      fontFamily: 'Karate',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        item.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: item.accentColor,
                            child: Center(
                              child: Icon(
                                item.icon,
                                size: 96,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.10),
                              Colors.black.withValues(alpha: 0.72),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 24,
                        right: 24,
                        bottom: 32,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                item.category,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item.origin,
                              style: karinaTheme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: karinaMaxWidth),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        karinaSidePadding,
                        24,
                        karinaSidePadding,
                        16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              _InfoChip(
                                icon: Icons.star_rounded,
                                label: '${item.rating} rating',
                              ),
                              _InfoChip(
                                icon: Icons.place_rounded,
                                label: item.origin,
                              ),
                              _InfoChip(
                                icon: Icons.attach_money_rounded,
                                label: '\$${item.price.toStringAsFixed(2)}',
                              ),
                              if (item.isFeatured)
                                const _InfoChip(
                                  icon: Icons.workspace_premium_rounded,
                                  label: 'Featured pick',
                                ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          DetailSection(
                            title: 'Description',
                            child: Text(
                              item.description,
                              style: karinaTheme.textTheme.bodyLarge?.copyWith(
                                height: 1.5,
                              ),
                            ),
                          ),
                          DetailSection(
                            title: 'Ingredients',
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: item.ingredients
                                  .map(
                                    (text) => Chip(label: Text(text)),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  karinaSidePadding,
                  0,
                  karinaSidePadding,
                  12,
                ),
                sliver: SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: karinaMaxWidth),
                      child: const Text(
                        'Recommended Sushi',
                        style: TextStyle(
                          fontFamily: 'Karate',
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  karinaSidePadding,
                  0,
                  karinaSidePadding,
                  40,
                ),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final related = relatedItems[index];
                    return SushiCard(item: related);
                  }, childCount: relatedItems.length),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: karinaColumns,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: karinaColumns >= 3 ? 0.80 : 0.74,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18), const SizedBox(width: 8), Text(label)],
      ),
    );
  }
}
