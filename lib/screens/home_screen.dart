import 'package:flutter/material.dart';

import '../services/product_item.dart';
import '../services/models.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<HomeContent> _karinaDataFuture;

  @override
  void initState() {
    super.initState();
    _karinaDataFuture = MockSushiService().loadHomeContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EE),
      body: FutureBuilder<HomeContent>(
        future: _karinaDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Failed to load content.'));
          }

          final data = snapshot.data;
          if (data == null) {
            return const Center(child: Text('No content available.'));
          }

          final karinaItems = [
            ...data.featuredItems,
            ...data.popularItems,
          ];

          return LayoutBuilder(
            builder: (context, constraints) {
              final karinaColumns = _gridCount(constraints.maxWidth);
              final karinaMaxWidth = constraints.maxWidth >= 1200
                  ? 1100.0
                  : 900.0;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: karinaMaxWidth),
                  child: ListView(
                    key: const Key('home_scroll'),
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    children: [
                      const _HeroBanner(),
                      const SizedBox(height: 24),
                      const Text(
                        'Categories',
                        style: TextStyle(
                          fontFamily: 'Karate',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 130,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.categories.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final category = data.categories[index];
                            return CategoryCard(
                              title: category.title,
                              icon: category.icon,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Featured Sushi',
                        style: TextStyle(
                          fontFamily: 'Karate',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _KarinaItemsGrid(
                        items: data.featuredItems,
                        columns: karinaColumns,
                        onTap: (item) => _openDetails(
                          context,
                          item,
                          karinaItems,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Popular Rolls',
                        style: TextStyle(
                          fontFamily: 'Karate',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _KarinaItemsGrid(
                        items: data.popularItems,
                        columns: karinaColumns,
                        onTap: (item) => _openDetails(
                          context,
                          item,
                          karinaItems,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  int _gridCount(double width) {
    if (width >= 1280) {
      return 4;
    }
    if (width >= 900) {
      return 3;
    }
    return 2;
  }

  void _openDetails(
    BuildContext context,
    SushiItem item,
    List<SushiItem> items,
  ) {
    final related = items
        .where((other) => other.name != item.name)
        .take(4)
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SushiDetailScreen(
          item: item,
          relatedItems: related,
        ),
      ),
    );
  }
}

class _KarinaItemsGrid extends StatelessWidget {
  final List<SushiItem> items;
  final int columns;
  final ValueChanged<SushiItem> onTap;

  const _KarinaItemsGrid({
    required this.items,
    required this.columns,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: columns >= 3 ? 0.80 : 0.74,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return SushiCard(item: item, onTap: () => onTap(item));
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: const Color(0xFFE67E22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeroChip(label: 'Saya Sushi Restaurant App'),
          SizedBox(height: 18),
          Text(
            'Fresh sushi, clean layout, fast browsing.',
            style: TextStyle(
              fontFamily: 'Karate',
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Explore nigiri, maki, sashimi, and drinks in a modern scrollable menu.',
            style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  final String label;

  const _HeroChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
