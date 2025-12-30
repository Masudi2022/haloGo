import 'package:flutter/material.dart';

class Explore extends StatefulWidget {
  const Explore({Key? key}) : super(key: key);

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  // Define color scheme
  final Color primaryColor = Colors.white;
  final Color lightGreen = Color(0xFF4CAF50);
  final Color lightGreenAccent = Color(0xFF81C784);
  final Color darkGreen = Color(0xFF2E7D32);
  
  String _selectedMainCategory = ''; // Empty means show category selection
  String _selectedSubCategory = 'All';
  String _selectedFilter = 'Nearby';
  final TextEditingController _searchController = TextEditingController();

  // Main Categories - User selects this first
  final List<Map<String, dynamic>> _mainCategories = [
    {
      'id': 'food',
      'icon': Icons.restaurant,
      'label': 'Food & Dining',
      'color': Color(0xFF4CAF50),
      'description': 'Restaurants, cafes, fast food, desserts',
      'subCategories': ['All', 'Fast Food', 'Cakes', 'BBQ', 'Biryani', 'Kisinia', 'Chips', 'Drinks'],
    },
    {
      'id': 'salon',
      'icon': Icons.cut,
      'label': 'Salon & Beauty',
      'color': Color(0xFFE91E63),
      'description': 'Haircuts, styling, skincare, grooming',
      'subCategories': ['All', 'Haircut', 'Facial', 'Manicure', 'Pedicure', 'Makeup', 'Massage'],
    },
    {
      'id': 'grocery',
      'icon': Icons.shopping_cart,
      'label': 'Grocery & Essentials',
      'color': Color(0xFF2196F3),
      'description': 'Daily essentials, vegetables, fruits',
      'subCategories': ['All', 'Vegetables', 'Fruits', 'Dairy', 'Snacks', 'Beverages', 'Cleaning'],
    },
    {
      'id': 'pharmacy',
      'icon': Icons.local_pharmacy,
      'label': 'Pharmacy & Health',
      'color': Color(0xFF9C27B0),
      'description': 'Medicines, health products, wellness',
      'subCategories': ['All', 'Medicines', 'Wellness', 'Baby Care', 'First Aid', 'Supplements'],
    },
    {
      'id': 'electronics',
      'icon': Icons.electrical_services,
      'label': 'Electronics',
      'color': Color(0xFFFF9800),
      'description': 'Mobile, accessories, gadgets',
      'subCategories': ['All', 'Mobile', 'Laptops', 'Accessories', 'Home Appliances'],
    },
    {
      'id': 'fashion',
      'icon': Icons.shopping_bag,
      'label': 'Fashion & Clothing',
      'color': Color(0xFF3F51B5),
      'description': 'Clothes, shoes, accessories',
      'subCategories': ['All', 'Men', 'Women', 'Kids', 'Accessories', 'Footwear'],
    },
  ];

  // Sample data for each category
  Map<String, List<Map<String, dynamic>>> _categoryItems = {
    'food': [
      {
        'name': 'Cheese Burger Combo',
        'restaurant': 'Burger Palace',
        'category': 'Fast Food',
        'price': 199,
        'rating': 4.5,
        'distance': '0.8 km',
        'image': '🍔',
        'description': 'Double cheese burger with fries & coke',
        'prepTime': '15-20 min',
      },
      {
        'name': 'Chocolate Fudge Cake',
        'restaurant': 'Sweet Heaven',
        'category': 'Cakes',
        'price': 299,
        'rating': 4.8,
        'distance': '1.2 km',
        'image': '🍰',
        'description': 'Rich chocolate cake with fudge frosting',
        'prepTime': '10-15 min',
      },
      {
        'name': 'Spicy Chicken BBQ',
        'restaurant': 'Grill Masters',
        'category': 'BBQ',
        'price': 349,
        'rating': 4.7,
        'distance': '0.5 km',
        'image': '🍖',
        'description': 'Grilled chicken with special BBQ sauce',
        'prepTime': '20-25 min',
      },
    ],
    'salon': [
      {
        'name': 'Men\'s Haircut',
        'salon': 'Style Studio',
        'category': 'Haircut',
        'price': 299,
        'rating': 4.6,
        'distance': '1.2 km',
        'image': '✂️',
        'description': 'Professional haircut with styling',
        'duration': '30-45 min',
      },
      {
        'name': 'Facial Treatment',
        'salon': 'Glow Spa',
        'category': 'Facial',
        'price': 899,
        'rating': 4.8,
        'distance': '0.8 km',
        'image': '💆',
        'description': 'Complete facial with massage',
        'duration': '60 min',
      },
      {
        'name': 'Manicure & Pedicure',
        'salon': 'Nail Art Studio',
        'category': 'Manicure',
        'price': 499,
        'rating': 4.7,
        'distance': '1.5 km',
        'image': '💅',
        'description': 'Full hand & foot care treatment',
        'duration': '45 min',
      },
    ],
    'grocery': [
      {
        'name': 'Fresh Vegetables Pack',
        'store': 'Green Mart',
        'category': 'Vegetables',
        'price': 149,
        'rating': 4.4,
        'distance': '0.9 km',
        'image': '🥦',
        'description': 'Fresh seasonal vegetables',
        'delivery': '30-45 min',
      },
      {
        'name': 'Organic Fruits Basket',
        'store': 'Nature\'s Best',
        'category': 'Fruits',
        'price': 399,
        'rating': 4.6,
        'distance': '1.8 km',
        'image': '🍎',
        'description': 'Assorted organic fruits',
        'delivery': '45-60 min',
      },
      {
        'name': 'Dairy Essentials',
        'store': 'Milk & More',
        'category': 'Dairy',
        'price': 249,
        'rating': 4.5,
        'distance': '1.0 km',
        'image': '🥛',
        'description': 'Milk, eggs, butter, cheese',
        'delivery': '20-30 min',
      },
    ],
    'pharmacy': [
      {
        'name': 'First Aid Kit',
        'pharmacy': 'Health Plus',
        'category': 'First Aid',
        'price': 199,
        'rating': 4.3,
        'distance': '0.7 km',
        'image': '🩹',
        'description': 'Complete first aid essentials',
        'delivery': '15-25 min',
      },
      {
        'name': 'Vitamin C Supplements',
        'pharmacy': 'Wellness Care',
        'category': 'Supplements',
        'price': 349,
        'rating': 4.7,
        'distance': '1.3 km',
        'image': '💊',
        'description': 'High-quality vitamin C tablets',
        'delivery': '25-35 min',
      },
    ],
    'electronics': [
      {
        'name': 'Wireless Earbuds',
        'store': 'Tech World',
        'category': 'Accessories',
        'price': 1299,
        'rating': 4.5,
        'distance': '2.0 km',
        'image': '🎧',
        'description': 'Bluetooth wireless earbuds',
        'delivery': '1-2 hours',
      },
      {
        'name': 'Phone Charger',
        'store': 'Gadget Hub',
        'category': 'Accessories',
        'price': 299,
        'rating': 4.2,
        'distance': '1.5 km',
        'image': '🔌',
        'description': 'Fast charging cable',
        'delivery': '45-60 min',
      },
    ],
    'fashion': [
      {
        'name': 'Casual T-Shirt',
        'store': 'Fashion Hub',
        'category': 'Men',
        'price': 499,
        'rating': 4.4,
        'distance': '1.8 km',
        'image': '👕',
        'description': 'Cotton casual t-shirt',
        'delivery': '1-2 days',
      },
      {
        'name': 'Running Shoes',
        'store': 'Sports Gear',
        'category': 'Footwear',
        'price': 1499,
        'rating': 4.6,
        'distance': '2.2 km',
        'image': '👟',
        'description': 'Comfortable running shoes',
        'delivery': '1-2 days',
      },
    ],
  };

  List<Map<String, dynamic>> get _filteredItems {
    if (_selectedMainCategory.isEmpty) return [];
    
    List<Map<String, dynamic>> filtered = _categoryItems[_selectedMainCategory] ?? [];
    
    // Filter by subcategory
    if (_selectedSubCategory != 'All') {
      filtered = filtered.where((item) => item['category'] == _selectedSubCategory).toList();
    }
    
    // Filter by location (simple simulation)
    if (_selectedFilter == 'Nearby') {
      filtered.sort((a, b) => double.parse(a['distance'].split(' ')[0])
          .compareTo(double.parse(b['distance'].split(' ')[0])));
    } else if (_selectedFilter == 'Rating') {
      filtered.sort((a, b) => b['rating'].compareTo(a['rating']));
    } else if (_selectedFilter == 'Price') {
      filtered.sort((a, b) => a['price'].compareTo(b['price']));
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    // Show category selection screen if no main category selected
    if (_selectedMainCategory.isEmpty) {
      return _buildCategorySelectionScreen();
    }
    
    // Show specific category home screen
    return _buildCategoryHomeScreen();
  }

  Widget _buildCategorySelectionScreen() {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Explore Services',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[900],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Choose what you need',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: lightGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.search,
                            color: lightGreen,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Search Bar
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for services...',
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          prefixIcon: Icon(Icons.search, color: lightGreen),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              // Categories Grid
              Padding(
                padding: const EdgeInsets.all(20),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: _mainCategories.length,
                  itemBuilder: (context, index) {
                    final category = _mainCategories[index];
                    return _MainCategoryCard(
                      category: category,
                      onTap: () {
                        setState(() {
                          _selectedMainCategory = category['id'];
                          _selectedSubCategory = 'All';
                        });
                      },
                    );
                  },
                ),
              ),
              
              // Recently Viewed
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recently Viewed',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _RecentServiceCard(
                            name: 'Burger Palace',
                            category: 'Food',
                            image: '🍔',
                            color: Colors.green[100]!,
                            onTap: () {
                              setState(() {
                                _selectedMainCategory = 'food';
                                _selectedSubCategory = 'All';
                              });
                            },
                          ),
                          const SizedBox(width: 12),
                          _RecentServiceCard(
                            name: 'Style Studio',
                            category: 'Salon',
                            image: '✂️',
                            color: Colors.pink[100]!,
                            onTap: () {
                              setState(() {
                                _selectedMainCategory = 'salon';
                                _selectedSubCategory = 'All';
                              });
                            },
                          ),
                          const SizedBox(width: 12),
                          _RecentServiceCard(
                            name: 'Green Mart',
                            category: 'Grocery',
                            image: '🥦',
                            color: Colors.blue[100]!,
                            onTap: () {
                              setState(() {
                                _selectedMainCategory = 'grocery';
                                _selectedSubCategory = 'All';
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryHomeScreen() {
    final currentCategory = _mainCategories.firstWhere(
      (cat) => cat['id'] == _selectedMainCategory,
      orElse: () => _mainCategories[0],
    );
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey[800]),
          onPressed: () {
            setState(() {
              _selectedMainCategory = '';
            });
          },
        ),
        title: Text(
          currentCategory['label'],
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.grey[900],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: lightGreen),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.filter_list, color: lightGreen),
            onPressed: _showFilterBottomSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          // Subcategories Horizontal Scroll
          Container(
            height: 80,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: currentCategory['subCategories'].length,
              itemBuilder: (context, index) {
                final subCat = currentCategory['subCategories'][index];
                bool isSelected = _selectedSubCategory == subCat;
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedSubCategory = subCat;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    margin: const EdgeInsets.only(right: 12, top: 16, bottom: 16),
                    decoration: BoxDecoration(
                      color: isSelected ? currentCategory['color'] : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? currentCategory['color'] : Colors.grey[300]!,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isSelected ? 0.08 : 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        subCat,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[700],
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Filter Chips
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: primaryColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'Nearby',
                    isSelected: _selectedFilter == 'Nearby',
                    onTap: () => setState(() => _selectedFilter = 'Nearby'),
                    color: currentCategory['color'],
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Rating',
                    isSelected: _selectedFilter == 'Rating',
                    onTap: () => setState(() => _selectedFilter = 'Rating'),
                    color: currentCategory['color'],
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Price',
                    isSelected: _selectedFilter == 'Price',
                    onTap: () => setState(() => _selectedFilter = 'Price'),
                    color: currentCategory['color'],
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Fast Delivery',
                    isSelected: _selectedFilter == 'Fast Delivery',
                    onTap: () => setState(() => _selectedFilter = 'Fast Delivery'),
                    color: currentCategory['color'],
                  ),
                ],
              ),
            ),
          ),
          
          // Items Grid
          Expanded(
            child: _filteredItems.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          currentCategory['icon'],
                          size: 80,
                          color: currentCategory['color'].withOpacity(0.3),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'No items found',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try selecting a different category',
                          style: TextStyle(
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    color: Colors.grey[50],
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: _filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = _filteredItems[index];
                        return _ServiceItemCard(
                          item: item,
                          categoryColor: currentCategory['color'],
                          onTap: () => _showServiceDetails(item, currentCategory),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _showServiceDetails(Map<String, dynamic> item, Map<String, dynamic> category) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: category['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      item['image'] as String,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['name'] as String,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['restaurant'] ?? item['salon'] ?? item['store'] ?? item['pharmacy'] ?? '',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber[700],
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item['rating'].toString(),
                          style: TextStyle(
                            color: Colors.amber[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              Text(
                item['description'] as String,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[700],
                ),
              ),
              
              const SizedBox(height: 20),
              
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: category['color'],
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item['distance'] as String,
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          category['id'] == 'food' || category['id'] == 'salon' 
                            ? Icons.access_time 
                            : Icons.local_shipping,
                          color: category['color'],
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item['prepTime'] ?? item['duration'] ?? item['delivery'] ?? '',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 25),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '₹${item['price']}',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: category['color'],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _showOrderConfirmation(item, category);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: category['color'],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: const Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  void _showOrderConfirmation(Map<String, dynamic> item, Map<String, dynamic> category) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        backgroundColor: category['color'],
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${category['id'] == 'food' ? 'Order' : 'Booking'} Confirmed!',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    item['name'] as String,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter Options',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              const Text(
                'Price Range',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _FilterOptionChip(label: 'Under ₹200'),
                  _FilterOptionChip(label: '₹200-₹500'),
                  _FilterOptionChip(label: '₹500-₹1000'),
                  _FilterOptionChip(label: 'Above ₹1000'),
                ],
              ),
              
              const SizedBox(height: 20),
              
              const Text(
                'Delivery Time',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _FilterOptionChip(label: 'Under 30 min'),
                  _FilterOptionChip(label: '30-60 min'),
                  _FilterOptionChip(label: '1-2 hours'),
                  _FilterOptionChip(label: 'Same day'),
                ],
              ),
              
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Apply Filters',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}

class _MainCategoryCard extends StatelessWidget {
  final Map<String, dynamic> category;
  final VoidCallback onTap;

  const _MainCategoryCard({
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: category['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                category['icon'],
                color: category['color'],
                size: 30,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              category['label'],
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              category['description'],
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentServiceCard extends StatelessWidget {
  final String name;
  final String category;
  final String image;
  final Color color;
  final VoidCallback onTap;

  const _RecentServiceCard({
    required this.name,
    required this.category,
    required this.image,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Center(
                child: Text(
                  image,
                  style: const TextStyle(fontSize: 35),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceItemCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final Color categoryColor;
  final VoidCallback onTap;

  const _ServiceItemCard({
    required this.item,
    required this.categoryColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Container
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      item['image'] as String,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber[600],
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            item['rating'].toString(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['name'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 4),
                        
                        Text(
                          item['restaurant'] ?? item['salon'] ?? item['store'] ?? item['pharmacy'] ?? '',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: categoryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item['distance'] as String,
                            style: TextStyle(
                              fontSize: 11,
                              color: categoryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          '₹${item['price']}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: categoryColor,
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
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.08 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _FilterOptionChip extends StatelessWidget {
  final String label;

  const _FilterOptionChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.grey[700],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}