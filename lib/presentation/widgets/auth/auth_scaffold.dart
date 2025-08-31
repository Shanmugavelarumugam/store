// widgets/auth/auth_scaffold.dart
import 'package:flutter/material.dart';

class AuthScaffold extends StatelessWidget {
  final String logoPath;
  final Widget child;
  final Color bgColor;

  const AuthScaffold({
    super.key,
    required this.child,
    this.logoPath = 'assets/logo/Free.png',
    this.bgColor = const Color(0xFFF2FEFE),
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 400 ? 16.0 : 24.0;
            final logoHeight = constraints.maxHeight * 0.25;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20 * scaleFactor,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    children: [
                      SizedBox(
                        height: logoHeight,
                        child: Image.asset(logoPath, fit: BoxFit.contain),
                      ),
                      SizedBox(height: 15 * scaleFactor),
                      child,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
