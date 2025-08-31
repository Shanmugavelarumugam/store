import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/bloc/product/product_bloc.dart';
import 'package:store/bloc/product/product_event.dart';
import 'package:store/bloc/search/search_bloc.dart';
import 'package:store/data/repositories/product_repository.dart';
import 'package:store/data/repositories/search_repository.dart';
import 'package:store/presentation/screens/Category/category_screen.dart';
import 'package:store/presentation/screens/cart/cart_screen.dart';
import 'package:store/presentation/screens/orders/orders_screen.dart';
import 'package:store/presentation/screens/wallet/wallet_screen.dart';
import 'package:store/presentation/widgets/home/app_drawer.dart';
import 'package:store/presentation/widgets/home/app_location_row.dart';
import 'package:store/presentation/widgets/home/app_search_bar.dart';
import 'package:store/presentation/widgets/home/bottom_nav_bar.dart';
import 'package:store/presentation/widgets/home/home_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final productRepository = ProductRepository();
  int? userId;

  late final ProductBloc productBloc;

  // Focus node to detect if search bar is active
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _loadUserId();
    productBloc = ProductBloc(productRepository)..add(LoadProducts());

    _searchFocusNode.addListener(() {
      setState(() {
        _isSearching = _searchFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    productBloc.close();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('user_id') ?? 0;
      print(
        '📂 All prefs after login: ${prefs.getKeys().map((k) => "$k=${prefs.get(k)}").join(", ")}',
      );
    });
  }

  List<Widget> _pages(double scaleFactor) => [
    BlocProvider.value(
      value: productBloc,
      child: HomeGrid(scaleFactor: scaleFactor),
    ),
    CategoryScreen(scaleFactor: scaleFactor),
    WalletScreen(scaleFactor: scaleFactor),
    CartScreen(userId: userId ?? 0),
    OrdersScreen(scaleFactor: scaleFactor),
    
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;

    if (userId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      drawer: const AppDrawer(),
      appBar: _selectedIndex == 0 ? _buildAppBar(scaleFactor) : null,
      body: GestureDetector(
        onTap: () {
          // Dismiss keyboard / search focus when tapping outside
          _searchFocusNode.unfocus();
        },
        child: _pages(scaleFactor)[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  AppBar _buildAppBar(double scaleFactor) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      elevation: 0,
      toolbarHeight: 180 * scaleFactor,
      flexibleSpace: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20 * scaleFactor),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 8 * scaleFactor),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Menu Button
                  Container(
                    width: 40 * scaleFactor,
                    height: 40 * scaleFactor,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6A5AE0).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Builder(
                      builder:
                          (context) => IconButton(
                            icon: Icon(
                              Icons.menu_rounded,
                              size: 20 * scaleFactor,
                              color: const Color(0xFF6A5AE0),
                            ),
                            onPressed: () => Scaffold.of(context).openDrawer(),
                          ),
                    ),
                  ),

                  // App Name
                  Text(
                    'ShopEasy',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF1A1A1A),
                      fontWeight: FontWeight.w700,
                      fontSize: 20 * scaleFactor,
                      letterSpacing: -0.5,
                    ),
                  ),

                  // Notification Bell
                  Stack(
                    children: [
                      Container(
                        width: 40 * scaleFactor,
                        height: 40 * scaleFactor,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6A5AE0).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.notifications_none_rounded,
                            size: 20 * scaleFactor,
                            color: const Color(0xFF6A5AE0),
                          ),
                          onPressed: () {},
                        ),
                      ),
                      Positioned(
                        right: 8 * scaleFactor,
                        top: 8 * scaleFactor,
                        child: Container(
                          width: 6 * scaleFactor,
                          height: 6 * scaleFactor,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF6B6B),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 12 * scaleFactor),

              // Search Bar with FocusNode
              BlocProvider(
                create: (_) => SearchBloc(SearchRepository()),
                child: AppSearchBar(
                  scaleFactor: scaleFactor,
                  userId: userId ?? 0,
                  focusNode: _searchFocusNode, // <- pass focus node
                ),
              ),

              SizedBox(height: 8 * scaleFactor),

              // Only show location row if not searching
              if (!_isSearching)
                AppLocationRow(
                  scaleFactor: scaleFactor,
                  onLocationTap: () async {
                    bool granted = await PermissionHelper.request(
                      Permission.location,
                    );
                    if (granted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Location access granted',
                            style: GoogleFonts.poppins(),
                          ),
                          backgroundColor: const Color(0xFF5EC9A9),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Location permission denied',
                            style: GoogleFonts.poppins(),
                          ),
                          backgroundColor: const Color(0xFFFF6B6B),
                        ),
                      );
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class PermissionHelper {
  static bool _isRequesting = false;

  static Future<bool> request(Permission permission) async {
    if (_isRequesting) return false;
    _isRequesting = true;
    try {
      var status = await permission.status;
      if (!status.isGranted) {
        status = await permission.request();
      }
      return status.isGranted;
    } finally {
      _isRequesting = false;
    }
  }
}
