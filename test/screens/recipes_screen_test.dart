import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_kit_flutter/models/recipe.dart';
import 'package:material_kit_flutter/screens/recipes_screen.dart';
import 'package:material_kit_flutter/widgets/card-small.dart';

void main() {
  group('RecipesScreen Widget Tests', () {
    // Helper to wrap widget for testing
    Widget createTestableWidget(Widget child) {
      return MaterialApp(
        home: child,
      );
    }

    testWidgets('Test Case 1: Verify basic UI elements render', (WidgetTester tester) async {
      // Pump the RecipesScreen
      await tester.pumpWidget(createTestableWidget(RecipesScreen()));
      await tester.pumpAndSettle(); // Allow UI to rebuild

      // Verify AppBar title
      expect(find.text('Recipes'), findsOneWidget);

      // Verify the search input field by hint text
      expect(find.widgetWithText(TextFormField, 'Search for recipes...'), findsOneWidget);
      // Alternatively, by type if it's unique enough or you add a Key
      // expect(find.byType(TextFormField), findsOneWidget);

      // Verify that the "Trending Recipes" title is visible
      // This depends on mockRecipes having trending items
      final trendingRecipes = mockRecipes.where((r) => r.isTrending).toList();
      if (trendingRecipes.isNotEmpty) {
        expect(find.text('Trending Recipes'), findsOneWidget);
      } else {
        expect(find.text('Trending Recipes'), findsNothing);
      }
    });

    testWidgets('Test Case 2: Verify recipe items are displayed from mock data', (WidgetTester tester) async {
      await tester.pumpWidget(createTestableWidget(RecipesScreen()));
      await tester.pumpAndSettle();

      // Verify trending recipe cards are displayed
      final trendingRecipes = mockRecipes.where((r) => r.isTrending).toList();
      if (trendingRecipes.isNotEmpty) {
        expect(find.byType(CardSmall), findsNWidgets(trendingRecipes.length));
        // Check for a specific trending recipe name within a CardSmall context if needed
        // Example: expect(find.descendant(of: find.byType(CardSmall), matching: find.text(trendingRecipes.first.name)), findsOneWidget);
         expect(find.text(trendingRecipes.first.name), findsWidgets); // It can be in CardSmall and ListTile
      }

      // Verify initial list of all recipes (or at least some of them)
      // The screen initially shows all mockRecipes in the ListView
      // We expect at least a few of them to be rendered as ListTiles.
      // Let's check for the first few mock recipes that are NOT trending (as trending are in CardSmall)
      // or simply check for some known recipe names.

      // Check for some specific recipe names in ListTiles
      // Spaghetti Carbonara is trending, so it will be in CardSmall and ListTile
      expect(find.text('Spaghetti Carbonara'), findsWidgets); // Finds in CardSmall and ListTile
      // Chicken Salad is not trending
      expect(find.text('Chicken Salad'), findsOneWidget);
      // Chocolate Cake is trending
      expect(find.text('Chocolate Cake'), findsWidgets); // Finds in CardSmall and ListTile

      // Verify that ListTiles are present for the recipes in the main list
      // Count should be total mock recipes initially
      expect(find.byType(ListTile), findsNWidgets(mockRecipes.length));
    });
  });
}
