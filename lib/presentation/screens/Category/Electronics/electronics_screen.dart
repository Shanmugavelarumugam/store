import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/presentation/widgets/Category/category_list.dart';
import 'package:store/presentation/widgets/Category/filter_bottom_sheet.dart';
import 'package:store/presentation/widgets/Category/product_card.dart';

class ElectronicsScreen extends StatefulWidget {
  const ElectronicsScreen({super.key});

  @override
  State<ElectronicsScreen> createState() => _ElectronicsScreenState();
}

class _ElectronicsScreenState extends State<ElectronicsScreen> {
  final List<Map<String, String>> subCategories = [
    {'name': 'Laptops', 'items': '124 products', 'color': '0xFF6A5AE0'},
    {'name': 'Smartphones', 'items': '98 products', 'color': '0xFFFF8FA2'},
    {'name': 'Smart Watches', 'items': '76 products', 'color': '0xFF5EC9A9'},
    {'name': 'Headphones', 'items': '54 products', 'color': '0xFFFFB74D'},
    {'name': 'Cameras', 'items': '43 products', 'color': '0xFF4FC3F7'},
    {'name': 'Gaming', 'items': '67 products', 'color': '0xFF9575CD'},
  ];

  final List<Map<String, dynamic>> demoProducts = [
    {
      'name': 'MacBook Pro 16"',
      'image': 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
      'price': '\$2,399',
      'rating': 4.8,
      'reviews': 124,
      'inStock': true,
      'isNew': true,
      'discount': 0,
    },

    {
      'name': 'Samsung Galaxy S23',
      'image': 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf',
      'price': '\$899',
      'rating': 4.7,
      'reviews': 189,
      'inStock': true,
      'isNew': true,
      'discount': 5,
    },
    {
      'name': 'Apple Watch Series 8',
      'image': 'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1',
      'price': '\$399',
      'rating': 4.8,
      'reviews': 167,
      'inStock': false,
      'isNew': false,
      'discount': 0,
    },
    {
      'name': 'Sony WH-1000XM5',
      'image': 'https://images.unsplash.com/photo-1519677100203-a0e668c92439',
      'price': '\$349',
      'rating': 4.9,
      'reviews': 287,
      'inStock': true,
      'isNew': false,
      'discount': 15,
    },
    {
      'name': 'Canon EOS R5',
      'image': 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32',
      'price': '\$3,899',
      'rating': 4.9,
      'reviews': 89,
      'inStock': true,
      'isNew': true,
      'discount': 8,
    },
    {
      'name': 'PlayStation 5',
      'image': 'https://images.unsplash.com/photo-1606813907291-d86efa9b94db',
      'price': '\$499',
      'rating': 4.8,
      'reviews': 312,
      'inStock': false,
      'isNew': false,
      'discount': 0,
    },
    {
      'name': 'iPad Pro 12.9"',
      'image': 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0',
      'price': '\$1,099',
      'rating': 4.7,
      'reviews': 156,
      'inStock': true,
      'isNew': true,
      'discount': 12,
    },
  ];

  int selectedIndex = 0;
  String _selectedSort = '';
  final Map<String, bool> _activeFilters = {
    'In Stock': false,
    'New Arrivals': false,
    'On Sale': false,
  };

  List<Map<String, dynamic>> get _filteredProducts {
    List<Map<String, dynamic>> filtered = List.from(demoProducts);

    if (_activeFilters['In Stock']!) {
      filtered = filtered.where((p) => p['inStock']).toList();
    }
    if (_activeFilters['New Arrivals']!) {
      filtered = filtered.where((p) => p['isNew']).toList();
    }
    if (_activeFilters['On Sale']!) {
      filtered = filtered.where((p) => p['discount'] > 0).toList();
    }

    switch (_selectedSort) {
      case 'price_low':
        filtered.sort(
          (a, b) => _parsePrice(a['price']).compareTo(_parsePrice(b['price'])),
        );
        break;
      case 'price_high':
        filtered.sort(
          (a, b) => _parsePrice(b['price']).compareTo(_parsePrice(a['price'])),
        );
        break;
      case 'rating':
        filtered.sort((a, b) => b['rating'].compareTo(a['rating']));
        break;
      case 'popular':
      default:
        filtered.sort((a, b) => b['reviews'].compareTo(a['reviews']));
        break;
    }

    return filtered;
  }

  double _parsePrice(String price) =>
      double.parse(price.replaceAll('\$', '').replaceAll(',', ''));

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (_) => FilterBottomSheet(
            activeFilters: _activeFilters,
            selectedSort: _selectedSort,
            onFiltersChanged:
                (filters) => setState(() => _activeFilters.addAll(filters)),
            onSortChanged: (sort) => setState(() => _selectedSort = sort),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentCategory = subCategories[selectedIndex]['name']!;
    final filteredProducts = _filteredProducts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Electronics',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A1A),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: Color(0xFF6A5AE0),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Color(0xFF6A5AE0)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: Color(0xFF6A5AE0),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.28,
            child: CategoryList(
              subCategories: subCategories,
              selectedIndex: selectedIndex,
              onTap: (i) => setState(() => selectedIndex = i),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: category name + filter icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            currentCategory,
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.filter_list_rounded,
                              color: Color(0xFF6A5AE0),
                            ),
                            onPressed: () => _showFilterSheet(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Badge below, can wrap if needed
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6A5AE0).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          '${filteredProducts.length} products',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: const Color(0xFF6A5AE0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_selectedSort.isNotEmpty ||
                      _activeFilters.containsValue(true))
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          if (_selectedSort.isNotEmpty)
                            FilterChip(
                              label: Text(
                                _getSortLabel(_selectedSort),
                                style: GoogleFonts.poppins(fontSize: 12),
                              ),
                              selected: true,
                              onSelected:
                                  (_) => setState(() => _selectedSort = ''),
                              backgroundColor: const Color(
                                0xFF6A5AE0,
                              ).withOpacity(0.1),
                              selectedColor: const Color(
                                0xFF6A5AE0,
                              ).withOpacity(0.2),
                              labelStyle: const TextStyle(
                                color: Color(0xFF6A5AE0),
                              ),
                              side: BorderSide.none,
                            ),
                          const SizedBox(width: 8),
                          ..._activeFilters.entries
                              .where((e) => e.value)
                              .map(
                                (filter) => Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: FilterChip(
                                    label: Text(
                                      filter.key,
                                      style: GoogleFonts.poppins(fontSize: 12),
                                    ),
                                    selected: true,
                                    onSelected:
                                        (selected) => setState(
                                          () =>
                                              _activeFilters[filter.key] =
                                                  selected,
                                        ),
                                    deleteIcon: const Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Color(0xFF5EC9A9),
                                    ),
                                    onDeleted:
                                        () => setState(
                                          () =>
                                              _activeFilters[filter.key] =
                                                  false,
                                        ),
                                    backgroundColor: const Color(
                                      0xFF5EC9A9,
                                    ).withOpacity(0.1),
                                    selectedColor: const Color(
                                      0xFF5EC9A9,
                                    ).withOpacity(0.2),
                                    labelStyle: const TextStyle(
                                      color: Color(0xFF5EC9A9),
                                    ),
                                    side: BorderSide.none,
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 0.5,
                          ),
                      itemCount: filteredProducts.length,
                      itemBuilder:
                          (context, i) =>
                              ProductCard(product: filteredProducts[i]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSortLabel(String sortValue) {
    switch (sortValue) {
      case 'price_low':
        return 'Price: Low to High';
      case 'price_high':
        return 'Price: High to Low';
      case 'rating':
        return 'Top Rated';
      case 'popular':
      default:
        return 'Most Popular';
    }
  }
}
