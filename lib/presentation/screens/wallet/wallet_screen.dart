import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class WalletScreen extends StatelessWidget {
  final double scaleFactor;
  const WalletScreen({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 375;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text(
          'My Wallet',
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E293B),
            fontWeight: FontWeight.w600,
            fontSize: 20 * scaleFactor,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Iconsax.notification,
              size: 22 * scaleFactor,
              color: const Color(0xFF64748B),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16 * scaleFactor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Store Wallet Balance Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24 * scaleFactor),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFF6B35), Color(0xFFFF8E35)],
                ),
                borderRadius: BorderRadius.circular(16 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B35).withOpacity(0.3),
                    blurRadius: 15 * scaleFactor,
                    offset: Offset(0, 6 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40 * scaleFactor,
                        height: 40 * scaleFactor,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10 * scaleFactor),
                        ),
                        child: Icon(
                          Iconsax.wallet_3,
                          size: 20 * scaleFactor,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 12 * scaleFactor),
                      Text(
                        'Store Wallet Balance',
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20 * scaleFactor),
                  Text(
                    '₹ 5,600.00',
                    style: GoogleFonts.poppins(
                      fontSize: 32 * scaleFactor,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 8 * scaleFactor),
                  Text(
                    'Available for shopping & payments',
                    style: GoogleFonts.poppins(
                      fontSize: 12 * scaleFactor,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24 * scaleFactor),

            // Quick Actions for E-commerce
            Row(
              children: [
                Expanded(
                  child: _buildStoreActionButton(
                    icon: Iconsax.add,
                    label: 'Add Money',
                    scaleFactor: scaleFactor,
                    onTap: () {},
                  ),
                ),
                SizedBox(width: 12 * scaleFactor),
                Expanded(
                  child: _buildStoreActionButton(
                    icon: Iconsax.card,
                    label: 'Pay Bills',
                    scaleFactor: scaleFactor,
                    onTap: () {},
                  ),
                ),
                SizedBox(width: 12 * scaleFactor),
                Expanded(
                  child: _buildStoreActionButton(
                    icon: Iconsax.gift,
                    label: 'Rewards',
                    scaleFactor: scaleFactor,
                    onTap: () {},
                  ),
                ),
              ],
            ),

            SizedBox(height: 24 * scaleFactor),

            // Store Benefits Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16 * scaleFactor),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8 * scaleFactor,
                    offset: Offset(0, 2 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wallet Benefits',
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: 12 * scaleFactor),
                  _buildBenefitItem(
                    icon: Iconsax.discount_shape,
                    text: '5% cashback on all orders',
                    scaleFactor: scaleFactor,
                  ),
                  _buildBenefitItem(
                    icon: Iconsax.lock,
                    text: 'Secure & instant payments',
                    scaleFactor: scaleFactor,
                  ),
                  _buildBenefitItem(
                    icon: Iconsax.clock,
                    text: 'Quick checkout process',
                    scaleFactor: scaleFactor,
                  ),
                ],
              ),
            ),

            SizedBox(height: 24 * scaleFactor),

            // Shopping Statistics
            Row(
              children: [
                Expanded(
                  child: _buildStoreStatCard(
                    title: 'Monthly Spending',
                    value: '₹ 8,200',
                    icon: Iconsax.shopping_cart,
                    color: const Color(0xFF6A5AE0),
                    scaleFactor: scaleFactor,
                  ),
                ),
                SizedBox(width: 12 * scaleFactor),
                Expanded(
                  child: _buildStoreStatCard(
                    title: 'Wallet Savings',
                    value: '₹ 1,200',
                    icon: Iconsax.money_tick, // ← use valid Iconsax icon
                    color: const Color(0xFF00B894),
                    scaleFactor: scaleFactor,
                  ),
                ),
              ],
            ),

            SizedBox(height: 24 * scaleFactor),

            // Transactions Header with Filter
            Row(
              children: [
                Text(
                  'Recent Transactions',
                  style: GoogleFonts.poppins(
                    fontSize: 18 * scaleFactor,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12 * scaleFactor,
                    vertical: 6 * scaleFactor,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8 * scaleFactor),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'This Month',
                        style: GoogleFonts.poppins(
                          fontSize: 11 * scaleFactor,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      SizedBox(width: 4 * scaleFactor),
                      Icon(
                        Iconsax.arrow_down_1,
                        size: 14 * scaleFactor,
                        color: const Color(0xFF64748B),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16 * scaleFactor),

            // E-commerce Transactions List
            Column(
              children: [
                _buildStoreTransactionTile(
                  icon: Iconsax.shopping_bag,
                  title: 'Grocery Order',
                  subtitle: 'Order #ORD12345',
                  amount: '-₹1,499.00',
                  date: 'Today, 2:30 PM',
                  status: 'Completed',
                  isExpense: true,
                  scaleFactor: scaleFactor,
                ),
                _buildStoreTransactionTile(
                  icon: Iconsax.refresh,
                  title: 'Refund Received',
                  subtitle: 'Order #ORD12340',
                  amount: '+₹899.00',
                  date: '13 Aug, 11:45 AM',
                  status: 'Refunded',
                  isExpense: false,
                  scaleFactor: scaleFactor,
                ),
                _buildStoreTransactionTile(
                  icon: Iconsax.add_circle,
                  title: 'Wallet Top Up',
                  subtitle: 'UPI Transfer',
                  amount: '+₹2,000.00',
                  date: '10 Aug, 9:30 AM',
                  status: 'Success',
                  isExpense: false,
                  scaleFactor: scaleFactor,
                ),
                _buildStoreTransactionTile(
                  icon: Iconsax.card,
                  title: 'Bill Payment',
                  subtitle: 'Electricity Bill',
                  amount: '-₹1,200.00',
                  date: '8 Aug, 4:15 PM',
                  status: 'Completed',
                  isExpense: true,
                  scaleFactor: scaleFactor,
                ),
                _buildStoreTransactionTile(
                  icon: Iconsax.gift,
                  title: 'Cashback Reward',
                  subtitle: 'Monthly Bonus',
                  amount: '+₹150.00',
                  date: '5 Aug, 6:20 PM',
                  status: 'Credited',
                  isExpense: false,
                  scaleFactor: scaleFactor,
                ),
              ],
            ),

            SizedBox(height: 20 * scaleFactor),

            // View All Transactions Button
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16 * scaleFactor),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scaleFactor),
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
              ),
              child: Center(
                child: Text(
                  'View All Transactions',
                  style: GoogleFonts.poppins(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6A5AE0),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20 * scaleFactor),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreActionButton({
    required IconData icon,
    required String label,
    required double scaleFactor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 16 * scaleFactor,
          horizontal: 8 * scaleFactor,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12 * scaleFactor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8 * scaleFactor,
              offset: Offset(0, 2 * scaleFactor),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 44 * scaleFactor,
              height: 44 * scaleFactor,
              decoration: BoxDecoration(
                color: const Color(0xFF6A5AE0).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10 * scaleFactor),
              ),
              child: Icon(
                icon,
                size: 20 * scaleFactor,
                color: const Color(0xFF6A5AE0),
              ),
            ),
            SizedBox(height: 8 * scaleFactor),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12 * scaleFactor,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1E293B),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitItem({
    required IconData icon,
    required String text,
    required double scaleFactor,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scaleFactor),
      child: Row(
        children: [
          Icon(icon, size: 16 * scaleFactor, color: const Color(0xFF6A5AE0)),
          SizedBox(width: 12 * scaleFactor),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 13 * scaleFactor,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required double scaleFactor,
  }) {
    return Container(
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8 * scaleFactor,
            offset: Offset(0, 2 * scaleFactor),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36 * scaleFactor,
            height: 36 * scaleFactor,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10 * scaleFactor),
            ),
            child: Icon(icon, size: 18 * scaleFactor, color: color),
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12 * scaleFactor,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: 4 * scaleFactor),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 16 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreTransactionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required String date,
    required String status,
    required bool isExpense,
    required double scaleFactor,
  }) {
    Color statusColor;
    switch (status) {
      case 'Completed':
        statusColor = const Color(0xFF00B894);
        break;
      case 'Refunded':
        statusColor = const Color(0xFF6A5AE0);
        break;
      case 'Success':
        statusColor = const Color(0xFF00B894);
        break;
      case 'Credited':
        statusColor = const Color(0xFF00B894);
        break;
      default:
        statusColor = const Color(0xFFFFA726);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12 * scaleFactor),
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6 * scaleFactor,
            offset: Offset(0, 2 * scaleFactor),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44 * scaleFactor,
            height: 44 * scaleFactor,
            decoration: BoxDecoration(
              color:
                  isExpense
                      ? const Color(0xFFFF4757).withOpacity(0.1)
                      : const Color(0xFF00B894).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10 * scaleFactor),
            ),
            child: Icon(
              icon,
              size: 20 * scaleFactor,
              color:
                  isExpense ? const Color(0xFFFF4757) : const Color(0xFF00B894),
            ),
          ),
          SizedBox(width: 16 * scaleFactor),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 4 * scaleFactor),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12 * scaleFactor,
                    color: const Color(0xFF64748B),
                  ),
                ),
                SizedBox(height: 4 * scaleFactor),
                Row(
                  children: [
                    Text(
                      date,
                      style: GoogleFonts.poppins(
                        fontSize: 10 * scaleFactor,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    SizedBox(width: 8 * scaleFactor),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6 * scaleFactor,
                        vertical: 2 * scaleFactor,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4 * scaleFactor),
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.poppins(
                          fontSize: 9 * scaleFactor,
                          color: statusColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color:
                      isExpense
                          ? const Color(0xFFFF4757)
                          : const Color(0xFF00B894),
                ),
              ),
              SizedBox(height: 4 * scaleFactor),
              if (isExpense)
                Text(
                  'Debited',
                  style: GoogleFonts.poppins(
                    fontSize: 10 * scaleFactor,
                    color: const Color(0xFF94A3B8),
                  ),
                )
              else
                Text(
                  'Credited',
                  style: GoogleFonts.poppins(
                    fontSize: 10 * scaleFactor,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
