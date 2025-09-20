import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/data/repositories/product_repository.dart';
import 'package:store/presentation/screens/cart/cart_screen.dart';
import 'package:store/presentation/screens/product/product_detail_screen.dart';
import 'package:store/presentation/widgets/Category/category_list.dart';
import 'package:store/presentation/widgets/Category/filter_bottom_sheet.dart';
import 'package:store/presentation/widgets/Category/product_card.dart';

class ClothingScreen extends StatefulWidget {
  final String category; // e.g. "Clothing"

  const ClothingScreen({super.key, required this.category});

  @override
  State<ClothingScreen> createState() => _ClothingScreenState();
}

class _ClothingScreenState extends State<ClothingScreen> {
  final ProductRepository _productRepo = ProductRepository();
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  // Clothing Subcategories with icons
  final List<Map<String, String>> subCategories = [
    {
      'name': 'Men\'s Clothing',
      'items': '245 products',
      'color': '0xFF6A5AE0',
      'icon': 'Icons.man',
    },
    {
      'name': 'Women\'s Clothing',
      'items': '312 products',
      'color': '0xFFFF8FA2',
      'icon': 'Icons.woman',
    },
    {
      'name': 'Kid\'s Clothing',
      'items': '187 products',
      'color': '0xFF5EC9A9',
      'icon': 'Icons.child_care',
    },
    {
      'name': 'Ethnic / Traditional',
      'items': '156 products',
      'color': '0xFFFFB74D',
      'icon': 'Icons.account_balance',
    },
    {
      'name': 'Sportswear',
      'items': '134 products',
      'color': '0xFF4FC3F7',
      'icon': 'Icons.sports_basketball',
    },
    {
      'name': 'Sleepwear',
      'items': '98 products',
      'color': '0xFF9575CD',
      'icon': 'Icons.night_shelter',
    },
    {
      'name': 'Underwear & Socks',
      'items': '167 products',
      'color': '0xFFFF7043',
      'icon': 'Icons.checkroom',
    },
    {
      'name': 'Occasion / Style',
      'items': '201 products',
      'color': '0xFF26C6DA',
      'icon': 'Icons.celebration',
    },
  ];

  // Helper method to get IconData from string
  IconData _getIconData(String iconString) {
    switch (iconString) {
      case 'Icons.man':
        return Icons.man;
      case 'Icons.woman':
        return Icons.woman;
      case 'Icons.child_care':
        return Icons.child_care;
      case 'Icons.account_balance':
        return Icons.account_balance;
      case 'Icons.sports_basketball':
        return Icons.sports_basketball;
      case 'Icons.night_shelter':
        return Icons.night_shelter;
      case 'Icons.checkroom':
        return Icons.checkroom;
      case 'Icons.celebration':
        return Icons.celebration;
      default:
        return Icons.shopping_bag;
    }
  }

  int selectedIndex = 0;
  String _selectedSort = '';
  final Map<String, bool> _activeFilters = {
    'In Stock': false,
    'New Arrivals': false,
    'On Sale': false,
  };

  late Future<List<Product>> _productsFuture;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    final currentSubCategory = subCategories[selectedIndex]['name']!;
    _productsFuture = _productRepo.getProductsBySubCategory(currentSubCategory);
  }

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

  void _filterProducts(String query) {
    final currentSubCategory = subCategories[selectedIndex]['name']!;
    setState(() {
      _productsFuture = _productRepo
          .getProductsBySubCategory(currentSubCategory)
          .then((products) {
            if (query.isEmpty) return products;
            return products
                .where(
                  (p) =>
                      p.name.toLowerCase().contains(query.toLowerCase()) ||
                      (p.description?.toLowerCase().contains(
                            query.toLowerCase(),
                          ) ??
                          false),
                )
                .toList();
          });
    });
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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 375;
    final scaleFactor = screenWidth / 390;
    final currentCategory = subCategories[selectedIndex]['name']!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(context, scaleFactor),
      body:
          _isSearching
              ? _buildSearchResults(context, scaleFactor)
              : Row(
                children: [
                  // Left subcategory list
                  _buildCategorySidebar(scaleFactor),
                  // Right content
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(16 * scaleFactor),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildHeaderSection(currentCategory, scaleFactor),
                          SizedBox(height: 8 * scaleFactor),
                          _buildProductCount(scaleFactor),
                          SizedBox(height: 16 * scaleFactor),
                          _buildFilterChips(scaleFactor),
                          SizedBox(height: 16 * scaleFactor),
                          _buildProductGrid(
                            context,
                            isSmallScreen,
                            scaleFactor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, double scaleFactor) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      title:
          _isSearching
              ? TextField(
                controller: _searchController,
                autofocus: true,
                style: GoogleFonts.poppins(
                  color: const Color(0xFF1E293B),
                  fontSize: 16 * scaleFactor,
                ),
                decoration: InputDecoration(
                  hintText: "Search clothing...",
                  hintStyle: GoogleFonts.poppins(
                    color: const Color(0xFF94A3B8),
                    fontSize: 16 * scaleFactor,
                  ),
                  border: InputBorder.none,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF64748B)),
                    onPressed: () {
                      setState(() {
                        _isSearching = false;
                        _searchController.clear();
                        _loadProducts();
                      });
                    },
                  ),
                ),
                onChanged: _filterProducts,
              )
              : Text(
                "Clothing",
                style: GoogleFonts.poppins(
                  color: const Color(0xFF1E293B),
                  fontSize: 20 * scaleFactor,
                  fontWeight: FontWeight.w600,
                ),
              ),
      leading:
          _isSearching
              ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF6A5AE0)),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchController.clear();
                    _loadProducts();
                  });
                },
              )
              : IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_rounded,
                  color: Color(0xFF6A5AE0),
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
      actions:
          _isSearching
              ? null
              : [
                IconButton(
                  icon: const Icon(Icons.search, color: Color(0xFF6A5AE0)),
                  onPressed: () {
                    setState(() => _isSearching = true);
                  },
                ),
                _buildCartIconWithBadge(context, scaleFactor),
                SizedBox(width: 8 * scaleFactor),
              ],
    );
  }

  Widget _buildCartIconWithBadge(BuildContext context, double scaleFactor) {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(
            Icons.shopping_cart_outlined,
            color: Color(0xFF6A5AE0),
          ),
          onPressed: () {
            final authState = context.read<AuthBloc>().state;
            int? userId;
            if (authState is LoginSuccess) {
              userId = authState.user.id;
            }
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CartScreen(userId: userId ?? 0),
              ),
            );
          },
        ),
        Positioned(
          right: 8 * scaleFactor,
          top: 8 * scaleFactor,
          child: Container(
            padding: EdgeInsets.all(4 * scaleFactor),
            decoration: const BoxDecoration(
              color: Color(0xFFFF4757),
              shape: BoxShape.circle,
            ),
            constraints: BoxConstraints(
              minWidth: 18 * scaleFactor,
              minHeight: 18 * scaleFactor,
            ),
            child: Text(
              '3',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 10 * scaleFactor,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategorySidebar(double scaleFactor) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.28,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: CategoryList(
        subCategories: subCategories,
        selectedIndex: selectedIndex,
        onTap: (i) {
          setState(() {
            selectedIndex = i;
            _loadProducts();
          });
        },
      ),
    );
  }

  Widget _buildHeaderSection(String currentCategory, double scaleFactor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            currentCategory,
            style: GoogleFonts.poppins(
              fontSize: 22 * scaleFactor,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1E293B),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6A5AE0), Color(0xFF8B78FF)],
              begin: Alignment.topLeft,
            ),
            borderRadius: BorderRadius.circular(12 * scaleFactor),
          ),
          child: IconButton(
            icon: const Icon(Icons.checkroom, color: Colors.white),
            onPressed: () => _showFilterSheet(context),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCount(double scaleFactor) {
    return FutureBuilder<List<Product>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12 * scaleFactor,
              vertical: 6 * scaleFactor,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16 * scaleFactor),
            ),
            child: Text(
              'Loading...',
              style: GoogleFonts.poppins(
                fontSize: 12 * scaleFactor,
                color: const Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: 12 * scaleFactor,
            vertical: 8 * scaleFactor,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF6A5AE0).withOpacity(0.1),
            borderRadius: BorderRadius.circular(16 * scaleFactor),
          ),
          child: Text(
            '${snapshot.data!.length} products',
            style: GoogleFonts.poppins(
              fontSize: 12 * scaleFactor,
              color: const Color(0xFF6A5AE0),
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilterChips(double scaleFactor) {
    if (_selectedSort.isEmpty && !_activeFilters.containsValue(true)) {
      return const SizedBox();
    }

    return SizedBox(
      height: 40 * scaleFactor,
      child: ListView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        children: [
          if (_selectedSort.isNotEmpty)
            Container(
              margin: EdgeInsets.only(right: 8 * scaleFactor),
              child: FilterChip(
                label: Text(
                  _getSortLabel(_selectedSort),
                  style: GoogleFonts.poppins(fontSize: 12 * scaleFactor),
                ),
                selected: true,
                onSelected: (_) => setState(() => _selectedSort = ''),
                backgroundColor: const Color(0xFF6A5AE0).withOpacity(0.1),
                selectedColor: const Color(0xFF6A5AE0).withOpacity(0.2),
                labelStyle: const TextStyle(color: Color(0xFF6A5AE0)),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8 * scaleFactor),
                ),
              ),
            ),
          ..._activeFilters.entries
              .where((e) => e.value)
              .map(
                (filter) => Container(
                  margin: EdgeInsets.only(right: 8 * scaleFactor),
                  child: FilterChip(
                    label: Text(
                      filter.key,
                      style: GoogleFonts.poppins(fontSize: 12 * scaleFactor),
                    ),
                    selected: true,
                    onSelected:
                        (selected) => setState(
                          () => _activeFilters[filter.key] = selected,
                        ),
                    deleteIcon: Icon(
                      Icons.close,
                      size: 16 * scaleFactor,
                      color: const Color(0xFF5EC9A9),
                    ),
                    onDeleted:
                        () =>
                            setState(() => _activeFilters[filter.key] = false),
                    backgroundColor: const Color(0xFF5EC9A9).withOpacity(0.1),
                    selectedColor: const Color(0xFF5EC9A9).withOpacity(0.2),
                    labelStyle: const TextStyle(color: Color(0xFF5EC9A9)),
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8 * scaleFactor),
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Widget _buildProductGrid(
    BuildContext context,
    bool isSmallScreen,
    double scaleFactor,
  ) {
    return Expanded(
      child: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFF6A5AE0),
                ),
                strokeWidth: 2,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48 * scaleFactor,
                    color: const Color(0xFF64748B),
                  ),
                  SizedBox(height: 16 * scaleFactor),
                  Text(
                    "Something went wrong",
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scaleFactor,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  SizedBox(height: 8 * scaleFactor),
                  Text(
                    "Please try again later",
                    style: GoogleFonts.poppins(
                      fontSize: 14 * scaleFactor,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            );
          }

          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 48 * scaleFactor,
                    color: const Color(0xFF64748B),
                  ),
                  SizedBox(height: 16 * scaleFactor),
                  Text(
                    "No products found",
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scaleFactor,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                  SizedBox(height: 8 * scaleFactor),
                  Text(
                    "Try a different category",
                    style: GoogleFonts.poppins(
                      fontSize: 14 * scaleFactor,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            );
          }

          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              int? userId;
              if (state is LoginSuccess) {
                userId = state.user.id;
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isSmallScreen ? 2 : 2,
                  mainAxisSpacing: 16 * scaleFactor,
                  crossAxisSpacing: 16 * scaleFactor,
                  childAspectRatio: isSmallScreen ? 0.65 : 0.7,
                  mainAxisExtent: 280 * scaleFactor,
                ),
                itemCount: products.length,
                itemBuilder: (context, i) {
                  final product = products[i];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => ProductDetailScreen(productId: product.id),
                        ),
                      );
                    },
                    child: ProductCard(product: product, userId: userId ?? 0),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSearchResults(BuildContext context, double scaleFactor) {
    return Padding(
      padding: EdgeInsets.all(16 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Search Results",
            style: GoogleFonts.poppins(
              fontSize: 18 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 16 * scaleFactor),
          Expanded(
            child: FutureBuilder<List<Product>>(
              future: _productsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        const Color(0xFF6A5AE0),
                      ),
                    ),
                  );
                }

                if (snapshot.hasError || snapshot.data == null) {
                  return Center(
                    child: Text(
                      "Error loading search results",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  );
                }

                final products = snapshot.data!;
                if (products.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48 * scaleFactor,
                          color: const Color(0xFF64748B),
                        ),
                        SizedBox(height: 16 * scaleFactor),
                        Text(
                          "No products found",
                          style: GoogleFonts.poppins(
                            fontSize: 16 * scaleFactor,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                        SizedBox(height: 8 * scaleFactor),
                        Text(
                          "Try different keywords",
                          style: GoogleFonts.poppins(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ListTile(
                      leading: Container(
                        width: 50 * scaleFactor,
                        height: 50 * scaleFactor,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(8 * scaleFactor),
                          image: DecorationImage(
                            image: NetworkImage(
                              product.image.isNotEmpty
                                  ? product.image
                                  : 'https://via.placeholder.com/50', // fallback image
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        product.name,
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          color: const Color(0xFF6A5AE0),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    ProductDetailScreen(productId: product.id),
                          ),
                        );
                      },
                    );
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
