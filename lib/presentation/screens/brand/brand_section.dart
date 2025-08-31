import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/brand/brand_bloc.dart';
import 'package:store/bloc/brand/brand_event.dart';
import 'package:store/bloc/brand/brand_state.dart';
import 'package:store/data/repositories/brand_repository.dart';
import 'package:store/presentation/screens/brand/brand_details.dart';

class BrandSection extends StatelessWidget {
  final double scaleFactor;
  const BrandSection({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => BrandBloc(repository: BrandRepository())..add(LoadBrands()),
      child: BlocBuilder<BrandBloc, BrandState>(
        builder: (context, state) {
          if (state is BrandLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BrandLoaded) {
            final brands = state.brands;
            if (brands.isEmpty) {
              return const SizedBox.shrink();
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 12 * scaleFactor,
                    bottom: 8 * scaleFactor,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Brands",
                        style: GoogleFonts.poppins(
                          fontSize: 16 * scaleFactor,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "See all",
                        style: GoogleFonts.poppins(
                          fontSize: 11 * scaleFactor,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6A5AE0),
                        ),
                      ),
                    ],
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true, // Ensures grid takes only required height
                  physics:
                      const NeverScrollableScrollPhysics(), // Disable inner scrolling
                  itemCount: brands.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 items in a row
                    mainAxisSpacing: 12, // vertical spacing
                    crossAxisSpacing: 12, // horizontal spacing
                    childAspectRatio: 1, // square shape
                  ),
                  itemBuilder: (context, index) {
                    final brand = brands[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => BrandDetailScreen(brandId: brand.id),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 30 * scaleFactor,
                            backgroundImage: NetworkImage(brand.logo),
                            backgroundColor: Colors.grey[200],
                          ),
                          SizedBox(height: 6 * scaleFactor),
                          Text(
                            brand.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 11 * scaleFactor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            );
          } else if (state is BrandError) {
            return Center(
              child: Text(
                "Error loading brands: ${state.message}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
