import 'package:flutter/material.dart';
import 'package:material_kit_flutter/models/recipe.dart';
import 'package:material_kit_flutter/widgets/card-small.dart'; // Added for trending recipes

class RecipesScreen extends StatefulWidget {
  @override
  _RecipesScreenState createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<Recipe> _filteredRecipes = [];
  List<Recipe> _trendingRecipes = []; // Added for trending recipes

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
        _filterRecipes();
      });
    });
    // Initialize with all recipes
    _filteredRecipes.addAll(mockRecipes);
    _filterRecipes(); // Initial call to populate the list

    // Populate trending recipes
    _trendingRecipes = mockRecipes.where((recipe) => recipe.isTrending).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterRecipes() {
    _filteredRecipes.clear();
    if (_searchQuery.isEmpty) {
      _filteredRecipes.addAll(mockRecipes);
    } else {
      _filteredRecipes.addAll(mockRecipes.where(
          (recipe) => recipe.name.toLowerCase().contains(_searchQuery.toLowerCase())));
    }
    setState(() {}); // Ensure UI rebuilds after filtering
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipes'),
      ),
      body: Column(
        children: [
          // Trending Recipes Section
          if (_trendingRecipes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0, bottom: 8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Trending Recipes',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          if (_trendingRecipes.isNotEmpty)
            Container(
              height: 180, // Adjust height as needed
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _trendingRecipes.length,
                itemBuilder: (context, index) {
                  final recipe = _trendingRecipes[index];
                  return Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 8.0, bottom: 8.0, top: 8.0),
                    child: CardSmall(
                      title: recipe.name,
                      img: recipe.imageUrl,
                      tap: () {
                        // Optional: Handle tap, e.g., navigate to recipe details
                      },
                    ),
                  );
                },
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16.0), // Adjusted padding
            child: TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for recipes...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  // Removed BorderSide.none to use default from theme or make it visible
                ),
                filled: true,
                fillColor: Colors.grey[200], // Kept light grey fill
              ),
            ),
          ),
          Expanded(
            child: _filteredRecipes.isEmpty && _searchQuery.isNotEmpty
                ? Center(
                    child: Text('No recipes found for "$_searchQuery"'),
                  )
                : ListView.builder(
                    itemCount: _filteredRecipes.length,
                    itemBuilder: (context, index) {
                      final recipe = _filteredRecipes[index];
                      return ListTile(
                        title: Text(recipe.name),
                        subtitle: Text('${recipe.category} - ${recipe.prepTime}'), // Added subtitle for more info
                        leading: recipe.imageUrl.isNotEmpty
                            ? ClipRRect( // Added ClipRRect for rounded corners on images
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  recipe.imageUrl,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => 
                                    SizedBox(width: 50, height: 50, child: Icon(Icons.broken_image, size: 30)),
                                ),
                              )
                            : SizedBox(width: 50, height: 50, child: Icon(Icons.image_not_supported, size: 30)),
                        onTap: () {
                          // Handle recipe tap, e.g., navigate to recipe details screen
                          // Navigator.push(context, MaterialPageRoute(builder: (context) => RecipeDetailScreen(recipe: recipe)));
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
