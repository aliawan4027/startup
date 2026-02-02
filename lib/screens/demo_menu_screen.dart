import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/webar_screen.dart';

/// Demo Menu Screen
/// Shows a demo food menu with items that can be viewed in AR
/// This is a placeholder for a real restaurant menu
class DemoMenuScreen extends StatefulWidget {
  const DemoMenuScreen({super.key});

  @override
  State<DemoMenuScreen> createState() => _DemoMenuScreenState();
}

class _DemoMenuScreenState extends State<DemoMenuScreen> {
  // Demo menu items
  final List<MenuItem> _menuItems = [
    MenuItem(
      id: 1,
      name: 'Classic Burger',
      description:
          'Juicy beef patty with lettuce, tomato, and our special sauce',
      price: '\$12.99',
      imageUrl: 'assets/images/burger.jpg',
      arUrl: 'https://your-github-pages-url.com/webar/burger.html',
      category: 'Burgers',
      calories: 650,
    ),
    MenuItem(
      id: 2,
      name: 'Cheese Pizza',
      description: 'Fresh mozzarella with tomato sauce on crispy dough',
      price: '\$10.99',
      imageUrl: 'assets/images/pizza.jpg',
      arUrl: 'https://your-github-pages-url.com/webar/pizza.html',
      category: 'Pizza',
      calories: 850,
    ),
    MenuItem(
      id: 3,
      name: 'Caesar Salad',
      description: 'Crisp romaine lettuce with parmesan and croutons',
      price: '\$8.99',
      imageUrl: 'assets/images/salad.jpg',
      arUrl: 'https://your-github-pages-url.com/webar/salad.html',
      category: 'Salads',
      calories: 320,
    ),
    MenuItem(
      id: 4,
      name: 'Grilled Chicken',
      description: 'Tender grilled chicken breast with herbs and spices',
      price: '\$14.99',
      imageUrl: 'assets/images/chicken.jpg',
      arUrl: 'https://your-github-pages-url.com/webar/chicken.html',
      category: 'Grill',
      calories: 450,
    ),
    MenuItem(
      id: 5,
      name: 'Ice Cream Sundae',
      description: 'Vanilla ice cream with chocolate sauce and toppings',
      price: '\$6.99',
      imageUrl: 'assets/images/icecream.jpg',
      arUrl: 'https://your-github-pages-url.com/webar/icecream.html',
      category: 'Desserts',
      calories: 520,
    ),
  ];

  String _selectedCategory = 'All';

  /// Get unique categories from menu items
  List<String> get _categories {
    final categories = [
      'All',
      ..._menuItems.map((item) => item.category).toSet(),
    ];
    return categories;
  }

  /// Get filtered menu items based on selected category
  List<MenuItem> get _filteredItems {
    if (_selectedCategory == 'All') {
      return _menuItems;
    }
    return _menuItems
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[400],
        foregroundColor: Colors.white,
        title: const Text('Demo Menu'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Category Filter
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;

                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: Colors.orange[400],
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.orange[400],
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),

          // Menu Items Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _filteredItems.length,
                itemBuilder: (context, index) {
                  final item = _filteredItems[index];
                  return _buildMenuItemCard(item);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build menu item card widget
  Widget _buildMenuItemCard(MenuItem item) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showMenuItemDetails(item),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder Image
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  color: Colors.orange[100],
                ),
                child: Icon(
                  Icons.restaurant,
                  size: 48,
                  color: Colors.orange[400],
                ),
              ),
            ),

            // Item Details
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      item.description,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const Spacer(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.price,
                          style: TextStyle(
                            color: Colors.orange[600],
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${item.calories} cal',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.orange[700],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Show menu item details in bottom sheet
  void _showMenuItemDetails(MenuItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Item Name
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Category and Price
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.category,
                      style: TextStyle(
                        color: Colors.orange[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    item.price,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[600],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Description
              Text(
                item.description,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 16),

              // Calories
              Row(
                children: [
                  Icon(Icons.local_fire_department, color: Colors.orange[400]),
                  const SizedBox(width: 8),
                  Text(
                    '${item.calories} calories',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ],
              ),

              const Spacer(),

              // View in AR Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WebARScreen(url: item.arUrl),
                      ),
                    );
                  },
                  icon: const Icon(Icons.view_in_ar),
                  label: const Text('View in AR'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange[400],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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

/// Menu item model
class MenuItem {
  final int id;
  final String name;
  final String description;
  final String price;
  final String imageUrl;
  final String arUrl;
  final String category;
  final int calories;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.arUrl,
    required this.category,
    required this.calories,
  });
}
