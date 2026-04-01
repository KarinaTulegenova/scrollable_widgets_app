import 'package:flutter/material.dart';

import 'product_item.dart';

class HomeContent {
  final List<({String title, IconData icon})> categories;
  final List<SushiItem> featuredItems;
  final List<SushiItem> popularItems;

  const HomeContent({
    required this.categories,
    required this.featuredItems,
    required this.popularItems,
  });
}

class MockSushiService {
  Future<HomeContent> loadHomeContent() async {
    await Future.delayed(const Duration(seconds: 2));

    return const HomeContent(
      categories: [
        (title: 'Nigiri', icon: Icons.rice_bowl_rounded),
        (title: 'Maki', icon: Icons.blur_circular_rounded),
        (title: 'Sashimi', icon: Icons.set_meal_rounded),
        (title: 'Drinks', icon: Icons.local_drink_rounded),
      ],
      featuredItems: [
        SushiItem(
          name: 'Salmon Nigiri',
          description:
              'Silky salmon over hand-pressed rice with a clean buttery finish and a touch of wasabi.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=1200',
          icon: Icons.set_meal_rounded,
          accentColor: Colors.deepOrange,
          category: 'Nigiri',
          rating: 4.9,
          ingredients: ['Salmon', 'Sushi rice', 'Wasabi', 'Soy glaze'],
          origin: 'Hokkaido Selection',
          isFeatured: true,
        ),
        SushiItem(
          name: 'Tuna Sashimi',
          description:
              'Thick-cut tuna slices served chilled for a bright pure flavor and delicate texture.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1617196034796-73dfa7b1fd56?w=1200',
          icon: Icons.lunch_dining_rounded,
          accentColor: Colors.redAccent,
          category: 'Sashimi',
          rating: 4.8,
          ingredients: ['Bluefin tuna', 'Daikon', 'Shiso leaf', 'Ponzu'],
          origin: 'Tokyo Market Cut',
          isFeatured: true,
        ),
      ],
      popularItems: [
        SushiItem(
          name: 'California Roll',
          description:
              'A balanced maki roll with crab mix, avocado, and cucumber wrapped in toasted sesame.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1553621042-f6e147245754?w=1200',
          icon: Icons.blur_circular_rounded,
          accentColor: Colors.orangeAccent,
          category: 'Maki',
          rating: 4.7,
          ingredients: ['Crab mix', 'Avocado', 'Cucumber', 'Sesame'],
          origin: 'House Favorite',
          isFeatured: false,
        ),
        SushiItem(
          name: 'Dragon Roll',
          description:
              'Shrimp tempura roll topped with avocado ribbons and sweet eel sauce for a richer bite.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1611143669185-af224c5e3252?w=1200',
          icon: Icons.ramen_dining_rounded,
          accentColor: Colors.green,
          category: 'Maki',
          rating: 4.9,
          ingredients: ['Shrimp tempura', 'Avocado', 'Nori', 'Eel sauce'],
          origin: 'Chef Signature',
          isFeatured: false,
        ),
        SushiItem(
          name: 'Ebi Nigiri',
          description:
              'Sweet shrimp nigiri with a light citrus finish and compact seasoned rice.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1541696432-82c6da8ce7bf?w=1200',
          icon: Icons.set_meal_rounded,
          accentColor: Colors.cyan,
          category: 'Nigiri',
          rating: 4.6,
          ingredients: ['Shrimp', 'Rice', 'Yuzu', 'Nori crisp'],
          origin: 'Osaka Coast',
          isFeatured: false,
        ),
        SushiItem(
          name: 'Matcha Cooler',
          description:
              'Iced matcha drink with milk foam, made to pair with lighter sushi sets and sashimi plates.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?w=1200',
          icon: Icons.local_cafe_rounded,
          accentColor: Colors.teal,
          category: 'Drinks',
          rating: 4.5,
          ingredients: ['Matcha', 'Milk foam', 'Ice', 'Brown sugar syrup'],
          origin: 'Kyoto Bar',
          isFeatured: false,
        ),
        SushiItem(
          name: 'Rainbow Roll',
          description:
              'Crab and avocado maki topped with salmon, tuna, and shrimp for a colorful tasting plate.',
          price: 5.00,
          imageUrl:
              'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=1200',
          icon: Icons.blur_circular_rounded,
          accentColor: Colors.purple,
          category: 'Maki',
          rating: 4.8,
          ingredients: ['Salmon', 'Tuna', 'Shrimp', 'Avocado'],
          origin: 'Premium Platter',
          isFeatured: false,
        ),
      ],
    );
  }
}
