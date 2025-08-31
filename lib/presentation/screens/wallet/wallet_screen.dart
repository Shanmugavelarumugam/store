import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WalletScreen extends StatelessWidget {
  final double scaleFactor;
  const WalletScreen({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FEFE),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 2,
        title: Text(
          'Wallet',
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22 * scaleFactor,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16 * scaleFactor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20 * scaleFactor),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10 * scaleFactor,
                    offset: Offset(0, 4 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Balance',
                    style: GoogleFonts.poppins(
                      fontSize: 14 * scaleFactor,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8 * scaleFactor),
                  Text(
                    '₹ 5,600.00',
                    style: GoogleFonts.poppins(
                      fontSize: 26 * scaleFactor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24 * scaleFactor),
            Text(
              'Recent Transactions',
              style: GoogleFonts.poppins(
                fontSize: 16 * scaleFactor,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12 * scaleFactor),
            Expanded(
              child: ListView(
                children: [
                  _transactionTile(
                    title: 'Recharge',
                    amount: '-₹150.00',
                    date: '15 Aug 2025',
                    scaleFactor: scaleFactor,
                  ),
                  _transactionTile(
                    title: 'Refund',
                    amount: '+₹200.00',
                    date: '13 Aug 2025',
                    scaleFactor: scaleFactor,
                  ),
                  _transactionTile(
                    title: 'Top Up',
                    amount: '+₹2,000.00',
                    date: '10 Aug 2025',
                    scaleFactor: scaleFactor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _transactionTile({
    required String title,
    required String amount,
    required String date,
    required double scaleFactor,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12 * scaleFactor),
      padding: EdgeInsets.all(12 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8 * scaleFactor,
            offset: Offset(0, 3 * scaleFactor),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 4 * scaleFactor),
              Text(
                date,
                style: GoogleFonts.poppins(
                  fontSize: 12 * scaleFactor,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          Text(
            amount,
            style: GoogleFonts.poppins(
              fontSize: 14 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: amount.startsWith('-') ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
