// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:blog/pages/SignIn_Page.dart';
import 'package:blog/pages/_cartPage.dart';
import 'package:blog/pages/_ecommercePage.dart';
import 'package:flutter/material.dart';
import 'package:blog/pages/blogMainPage.dart';

class BlogHomePage extends StatefulWidget {
  const BlogHomePage({super.key});

  @override
  State<BlogHomePage> createState() => _BlogHomePageState();
}

class _BlogHomePageState extends State<BlogHomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _pageindex = 0;
  String pageTitle = "NewsApp";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      extendBody:
          true, // Allows smooth content flow behind the floating glass bottom bar
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white.withOpacity(0.92),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.newspaper_rounded,
                color: Color(0xFF2563EB),
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              pageTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 21,
                color: Color(0xFF0F172A),
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          _buildAppBarAction(
            icon: Icons.share_rounded,
            onPressed: () => debugPrint("Share tapped"),
          ),
          const SizedBox(width: 8),
          _buildAppBarAction(
            icon: Icons.search_rounded,
            onPressed: () => debugPrint("Search tapped"),
          ),
          const SizedBox(width: 14),
        ],
      ),
      body: IndexedStack(
        index: _pageindex,
        children: [const BlogMainPage(), EcommercePage(), CartPage()],
      ),
      bottomNavigationBar: _buildGlassBottomNav(),
    );
  }

  // --- Circular AppBar Action Buttons ---
  Widget _buildAppBarAction({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 19, color: const Color(0xFF334155)),
        onPressed: onPressed,
      ),
    );
  }

  // --- Frosted Glass Floating Bottom Navigation Bar ---
  Widget _buildGlassBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 0, 18, 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.6), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            selectedItemColor: const Color(0xFF2563EB),
            unselectedItemColor: const Color(0xFF94A3B8),
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            currentIndex: _pageindex,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                activeIcon: Icon(Icons.home_filled),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined),
                activeIcon: Icon(Icons.shopping_bag_rounded),
                label: "Ecommerce",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart_rounded),
                label: "Cart",
              ),
            ],
            onTap: (int currentIndex) {
              if (currentIndex == 4) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SigninPage()),
                );
              } else {
                setState(() {
                  _pageindex = currentIndex;
                  if (currentIndex == 0) {
                    pageTitle = "NewsApp";
                  } else if (currentIndex == 1) {
                    pageTitle = "Ecommerce";
                  } else {
                    pageTitle = "Cart";
                  }
                });
              }
            },
          ),
        ),
      ),
    );
  }
}
