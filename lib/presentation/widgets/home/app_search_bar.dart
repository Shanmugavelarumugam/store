import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:store/bloc/search/search_bloc.dart';
import 'package:store/bloc/search/search_event.dart';
import 'package:store/bloc/search/search_state.dart';
import 'package:store/data/models/search_model.dart';
import 'package:iconsax/iconsax.dart';

class AppSearchBar extends StatefulWidget {
  final double scaleFactor;
  final int userId;
  final FocusNode? focusNode; // <-- Add this

  const AppSearchBar({
    super.key,
    required this.scaleFactor,
    required this.userId,
    this.focusNode, // <-- optional external focus node

  });

  @override
  State<AppSearchBar> createState() => _AppSearchBarState();
}

class _AppSearchBarState extends State<AppSearchBar> {
  final TextEditingController _controller = TextEditingController();
  bool _showDropdown = false;
  FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(LoadSearchHistory(widget.userId));

    _controller.addListener(() {
      final query = _controller.text;
      if (query.isNotEmpty) {
        context.read<SearchBloc>().add(
          SearchQueryChanged(query, widget.userId),
        );
        setState(() => _showDropdown = true);
      } else {
        setState(() => _showDropdown = false);
      }
    });

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
        if (_focusNode.hasFocus && _controller.text.isEmpty) {
          _showDropdown = true;
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    final granted = status.isGranted;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          granted
              ? 'Microphone access granted'
              : 'Microphone permission denied',
          style: GoogleFonts.poppins(),
        ),
        backgroundColor:
            granted ? const Color(0xFF00B894) : const Color(0xFFFF4757),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _requestCameraPermission() async {
    final status = await Permission.camera.request();
    final granted = status.isGranted;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          granted ? 'Camera access granted' : 'Camera permission denied',
          style: GoogleFonts.poppins(),
        ),
        backgroundColor:
            granted ? const Color(0xFF00B894) : const Color(0xFFFF4757),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Professional Search Container
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow:
                _isFocused
                    ? [
                      BoxShadow(
                        color: const Color(0xFF6A5AE0).withOpacity(0.2),
                        blurRadius: 25,
                        spreadRadius: 2,
                        offset: const Offset(0, 8),
                      ),
                    ]
                    : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 4),
                      ),
                    ],
            border: Border.all(
              color: _isFocused ? const Color(0xFF6A5AE0) : Colors.transparent,
              width: _isFocused ? 1.5 : 0,
            ),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            style: GoogleFonts.poppins(
              fontSize: 15 * widget.scaleFactor,
              color: const Color(0xFF1E293B),
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 16, right: 12),
                child: Icon(
                  Iconsax.search_normal,
                  size: 22 * widget.scaleFactor,
                  color:
                      _isFocused
                          ? const Color(0xFF6A5AE0)
                          : const Color(0xFF94A3B8),
                ),
              ),
              hintText: 'Search products, brands, categories...',
              hintStyle: GoogleFonts.poppins(
                fontSize: 14 * widget.scaleFactor,
                color: const Color(0xFF94A3B8),
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                vertical: 16 * widget.scaleFactor,
                horizontal: 4 * widget.scaleFactor,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Voice search button
                    _buildProfessionalIconButton(
                      Iconsax.microphone_2,
                      _requestMicrophonePermission,
                      "Voice search",
                    ),
                    SizedBox(width: 4 * widget.scaleFactor),

                    // Visual search button
                    _buildProfessionalIconButton(
                      Iconsax.camera,
                      _requestCameraPermission,
                      "Visual search",
                    ),
                    SizedBox(width: 8 * widget.scaleFactor),
                  ],
                ),
              ),
            ),
            cursorColor: const Color(0xFF6A5AE0),
            cursorWidth: 1.5,
            cursorHeight: 20 * widget.scaleFactor,
          ),
        ),

        // Professional Dropdown Results
        if (_showDropdown)
          BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              List<SearchProduct> results = [];
              if (state is SearchLoaded) results = state.results;

              if (state is SearchHistoryLoaded && _controller.text.isEmpty) {
                return _buildProfessionalHistoryDropdown(state.history);
              }

              return _buildProfessionalResultsDropdown(results);
            },
          ),
      ],
    );
  }

  Widget _buildProfessionalIconButton(
    IconData icon,
    VoidCallback onTap,
    String tooltip,
  ) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 36 * widget.scaleFactor,
        height: 36 * widget.scaleFactor,
        decoration: BoxDecoration(
          color:
              _isFocused
                  ? const Color(0xFF6A5AE0).withOpacity(0.08)
                  : const Color(0xFFF1F5F9),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: Icon(
            icon,
            size: 18 * widget.scaleFactor,
            color:
                _isFocused ? const Color(0xFF6A5AE0) : const Color(0xFF64748B),
          ),
          onPressed: onTap,
          padding: EdgeInsets.zero,
          splashRadius: 20 * widget.scaleFactor,
        ),
      ),
    );
  }

  Widget _buildProfessionalResultsDropdown(List<SearchProduct> results) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child:
            results.isEmpty
                ? _buildProfessionalEmptyState(
                  "No results found",
                  Iconsax.search_normal,
                )
                : ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 300),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final product = results[index];
                      return _buildProfessionalProductItem(product);
                    },
                  ),
                ),
      ),
    );
  }

  Widget _buildProfessionalHistoryDropdown(List<SearchHistoryItem> history) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child:
            history.isEmpty
                ? _buildProfessionalEmptyState(
                  "No search history",
                  Iconsax.clock,
                )
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      child: Text(
                        "Recent searches",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF64748B),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    ...history
                        .map((item) => _buildProfessionalHistoryItem(item))
                        .toList(),
                  ],
                ),
      ),
    );
  }

  Widget _buildProfessionalProductItem(SearchProduct product) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: NetworkImage(product.image),
            fit: BoxFit.cover,
            onError:
                (_, __) => Container(
                  color: const Color(0xFFF8FAFC),
                  child: Icon(
                    Iconsax.gallery,
                    size: 20,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
          ),
        ),
      ),
      title: Text(
        product.name,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1E293B),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '₹${product.price.toStringAsFixed(2)}',
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF6A5AE0),
        ),
      ),
      onTap: () {
        _focusNode.unfocus();
        setState(() => _showDropdown = false);
        // Navigate to product detail
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      visualDensity: const VisualDensity(vertical: -2),
    );
  }

  Widget _buildProfessionalHistoryItem(SearchHistoryItem item) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Iconsax.clock, size: 18, color: const Color(0xFF64748B)),
      ),
      title: Text(
        item.query,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1E293B),
        ),
      ),
      trailing: IconButton(
        icon: Icon(Icons.close, size: 18, color: const Color(0xFF94A3B8)),
        onPressed: () {
          // context.read<SearchBloc>().add(
          //   RemoveSearchHistoryItem(item.id, widget.userId),
          // );
        },
        splashRadius: 16,
      ),
      onTap: () {
        _controller.text = item.query;
        context.read<SearchBloc>().add(
          SearchQueryChanged(item.query, widget.userId),
        );
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      visualDensity: const VisualDensity(vertical: -2),
    );
  }

  Widget _buildProfessionalEmptyState(String message, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: const Color(0xFFCBD5E1)),
          const SizedBox(height: 12),
          Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
