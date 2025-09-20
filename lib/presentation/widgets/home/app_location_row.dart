import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class AppLocationRow extends StatefulWidget {
  final double scaleFactor;
  final VoidCallback? onLocationTap;

  const AppLocationRow({
    super.key,
    required this.scaleFactor,
    this.onLocationTap,
  });

  @override
  State<AppLocationRow> createState() => _AppLocationRowState();
}

class _AppLocationRowState extends State<AppLocationRow> {
  String? _currentAddress;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    try {
      print("📍 Checking location permission...");
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        print("⚠️ Permission denied. Requesting now...");
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        print("🚫 Location permission denied permanently.");
        setState(() {
          _currentAddress = "Location permission denied";
          _isLoading = false;
        });
        return;
      }

      print("✅ Permission granted. Fetching current position...");
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print(
        "📌 Got position: Lat=${position.latitude}, Lng=${position.longitude}",
      );
      print(
        "🌍 Open in maps: https://www.google.com/maps?q=${position.latitude},${position.longitude}",
      );

      print("🔄 Converting coordinates to address...");
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String address =
            "${place.street}, ${place.locality}, ${place.administrativeArea}";
        print("🏠 Resolved address: $address");

        setState(() {
          _currentAddress = address;
          _isLoading = false;
        });
      } else {
        print("⚠️ No placemarks found.");
        setState(() {
          _currentAddress = "Unknown";
          _isLoading = false;
        });
      }
    } catch (e) {
      print("❌ Error while fetching location: $e");
      setState(() {
        _currentAddress = "Unable to fetch location";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onLocationTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12 * widget.scaleFactor,
          vertical: 8 * widget.scaleFactor,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF6A5AE0).withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 32 * widget.scaleFactor,
              height: 32 * widget.scaleFactor,
              decoration: BoxDecoration(
                color: const Color(0xFF6A5AE0).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.location_on_rounded,
                size: 18 * widget.scaleFactor,
                color: const Color(0xFF6A5AE0),
              ),
            ),
            SizedBox(width: 8 * widget.scaleFactor),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delivery to',
                    style: GoogleFonts.poppins(
                      fontSize: 10 * widget.scaleFactor,
                      color: const Color(0xFF666666),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    _isLoading
                        ? "Fetching location..."
                        : (_currentAddress ?? "Unknown"),
                    style: GoogleFonts.poppins(
                      fontSize: 12 * widget.scaleFactor,
                      color: const Color(0xFF1A1A1A),
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16 * widget.scaleFactor,
              color: const Color(0xFF888888),
            ),
          ],
        ),
      ),
    );
  }
}
