import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrdersScreen extends StatelessWidget {
  final double scaleFactor;
  const OrdersScreen({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    // Sample orders
    final orders = List.generate(
      5,
      (index) => <String, Object>{
        'orderId': 'ORD${1000 + index}',
        'date': '2025-08-${10 + index}',
        'total': 50.0 + index * 15,
        'status':
            index % 3 == 0
                ? 'Delivered'
                : index % 3 == 1
                ? 'Pending'
                : 'Cancelled',
      },
    );

    Color statusColor(String status) {
      switch (status) {
        case 'Delivered':
          return Colors.green;
        case 'Pending':
          return Colors.orange;
        case 'Cancelled':
          return Colors.red;
        default:
          return Colors.grey;
      }
    }

    return Padding(
      padding: EdgeInsets.all(16 * scaleFactor),
      child: Column(
        children: [
          Text(
            'My Orders',
            style: GoogleFonts.poppins(
              fontSize: 24 * scaleFactor,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16 * scaleFactor),
          Expanded(
            child: ListView.separated(
              itemCount: orders.length,
              separatorBuilder: (_, __) => SizedBox(height: 16 * scaleFactor),
              itemBuilder: (context, index) {
                final order = orders[index];

                final orderId = order['orderId'] as String;
                final date = order['date'] as String;
                final total = order['total'] as double;
                final status = order['status'] as String;

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16 * scaleFactor),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row: Order ID and Status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Order ID: $orderId',
                              style: GoogleFonts.poppins(
                                fontSize: 16 * scaleFactor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12 * scaleFactor,
                                vertical: 6 * scaleFactor,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor(status).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                status,
                                style: GoogleFonts.poppins(
                                  fontSize: 14 * scaleFactor,
                                  fontWeight: FontWeight.bold,
                                  color: statusColor(status),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12 * scaleFactor),
                        // Date and Total row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Date',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12 * scaleFactor,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                SizedBox(height: 4 * scaleFactor),
                                Text(
                                  date,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14 * scaleFactor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Total',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12 * scaleFactor,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                SizedBox(height: 4 * scaleFactor),
                                Text(
                                  '\$${total.toStringAsFixed(2)}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14 * scaleFactor,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 12 * scaleFactor),
                        // View Details button
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.blue.withOpacity(0.1),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16 * scaleFactor,
                                vertical: 8 * scaleFactor,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'View Details',
                              style: GoogleFonts.poppins(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                                fontSize: 14 * scaleFactor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
