class Recipe {
  final String id;
  final String name;
  final List<String> ingredients;
  final List<String> steps;
  final String imageUrl;
  final bool isTrending;
  final String category;
  final String prepTime;
  final String servings;

  Recipe({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.steps,
    required this.imageUrl,
    this.isTrending = false,
    required this.category,
    required this.prepTime,
    required this.servings,
  });
}

final List<Recipe> mockRecipes = [
  Recipe(
    id: '1',
    name: 'Spaghetti Carbonara',
    ingredients: ['Spaghetti', 'Eggs', 'Pancetta', 'Parmesan Cheese', 'Pepper'],
    steps: ['Boil spaghetti.', 'Fry pancetta.', 'Mix eggs and cheese.', 'Combine all.'],
    imageUrl: 'https://images.unsplash.com/photo-1588013243273-abadec870e02?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: true,
    category: 'Main Course',
    prepTime: '30 mins',
    servings: '4 servings',
  ),
  Recipe(
    id: '2',
    name: 'Chicken Salad',
    ingredients: ['Chicken Breast', 'Mayonnaise', 'Celery', 'Onion', 'Lettuce'],
    steps: ['Cook chicken and shred.', 'Chop celery and onion.', 'Mix all ingredients.', 'Serve on lettuce.'],
    imageUrl: 'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: false,
    category: 'Salad',
    prepTime: '20 mins',
    servings: '2 servings',
  ),
  Recipe(
    id: '3',
    name: 'Chocolate Cake',
    ingredients: ['Flour', 'Sugar', 'Cocoa Powder', 'Eggs', 'Milk', 'Butter'],
    steps: ['Preheat oven.', 'Mix dry ingredients.', 'Mix wet ingredients.', 'Combine all and bake.'],
    imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: true,
    category: 'Dessert',
    prepTime: '1 hour',
    servings: '8 servings',
  ),
  Recipe(
    id: '4',
    name: 'Beef Tacos',
    ingredients: ['Ground Beef', 'Taco Shells', 'Lettuce', 'Tomato', 'Cheese', 'Salsa'],
    steps: ['Cook ground beef with taco seasoning.', 'Warm taco shells.', 'Assemble tacos with toppings.'],
    imageUrl: 'https://images.unsplash.com/photo-1565299715199-866c917206bb?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: true,
    category: 'Main Course',
    prepTime: '25 mins',
    servings: '3 servings',
  ),
  Recipe(
    id: '5',
    name: 'Fruit Smoothie',
    ingredients: ['Banana', 'Strawberries', 'Blueberries', 'Yogurt', 'Milk'],
    steps: ['Combine all ingredients in a blender.', 'Blend until smooth.'],
    imageUrl: 'https://images.unsplash.com/photo-1610970881699-44a5587cabec?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: false,
    category: 'Beverage',
    prepTime: '5 mins',
    servings: '1 serving',
  ),
  Recipe(
    id: '6',
    name: 'Pancakes',
    ingredients: ['Flour', 'Milk', 'Eggs', 'Sugar', 'Baking Powder', 'Butter'],
    steps: ['Mix dry ingredients.', 'Mix wet ingredients.', 'Combine all.', 'Cook on a griddle.'],
    imageUrl: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: true,
    category: 'Breakfast',
    prepTime: '20 mins',
    servings: '4 servings',
  ),
    Recipe(
    id: '7',
    name: 'Tomato Soup',
    ingredients: ['Tomatoes', 'Onion', 'Garlic', 'Vegetable Broth', 'Cream', 'Basil'],
    steps: ['Sauté onion and garlic.', 'Add tomatoes and broth, simmer.', 'Blend soup until smooth.', 'Stir in cream and basil.'],
    imageUrl: 'https://images.unsplash.com/photo-1553787499-6f9133860278?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=60',
    isTrending: false,
    category: 'Soup',
    prepTime: '40 mins',
    servings: '4 servings',
  ),
];
