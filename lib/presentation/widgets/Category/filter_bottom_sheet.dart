import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterBottomSheet extends StatefulWidget {
  final Map<String, bool> activeFilters;
  final String selectedSort;
  final Function(Map<String, bool>) onFiltersChanged;
  final Function(String) onSortChanged;

  const FilterBottomSheet({
    super.key,
    required this.activeFilters,
    required this.selectedSort,
    required this.onFiltersChanged,
    required this.onSortChanged,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late Map<String, bool> _tempFilters;
  late String _tempSort;

  @override
  void initState() {
    super.initState();
    _tempFilters = Map.from(widget.activeFilters);
    _tempSort = widget.selectedSort;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter & Sort',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Sort By',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              _buildSortChip('Popular', 'popular'),
              _buildSortChip('Price: Low to High', 'price_low'),
              _buildSortChip('Price: High to Low', 'price_high'),
              _buildSortChip('Top Rated', 'rating'),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Filters',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Column(
            children: [
              _buildFilterSwitch('In Stock', 'Show only products in stock'),
              _buildFilterSwitch('New Arrivals', 'Show new arrivals only'),
              _buildFilterSwitch('On Sale', 'Show products on sale'),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onFiltersChanged(_tempFilters);
                widget.onSortChanged(_tempSort);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A5AE0),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Apply Filters',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortChip(String label, String value) {
    final isSelected = _tempSort == value;
    return ChoiceChip(
      label: Text(label, style: GoogleFonts.poppins(fontSize: 12)),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _tempSort = isSelected ? '' : value;
        });
      },
      selectedColor: const Color(0xFF6A5AE0),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF666666),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
    );
  }

  Widget _buildFilterSwitch(String title, String subtitle) {
    return SwitchListTile(
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
      ),
      value: _tempFilters[title] ?? false,
      onChanged: (value) => setState(() => _tempFilters[title] = value),
      activeColor: const Color(0xFF6A5AE0),
    );
  }
}
