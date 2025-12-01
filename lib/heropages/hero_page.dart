import 'package:flutter/material.dart';
import 'package:crave/colorss.dart';
import 'package:crave/landing/pages/landing_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HeroPage extends StatefulWidget {
  const HeroPage({Key? key}) : super(key: key);

  @override
  State<HeroPage> createState() => _HeroPageState();
}

class _HeroPageState extends State<HeroPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<HeroContent> _heroPages = [
    HeroContent(
      title: 'Discover\nAmazing Dishes',
      description: 'Find the best dishes near you, shared by real food lovers in your community',
      image: 'assets/images/hero1.png', // Add your images
      gradient: [AppColors.primaryOrange, AppColors.primaryRed],
    ),
    HeroContent(
      title: 'Share Your\nCulinary Journey',
      description: 'Post your favorite dishes, review restaurants, and inspire others with your food discoveries',
      image: 'assets/images/hero2.png', // Add your images
      gradient: [AppColors.primaryRed, Colors.purple.shade400],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LandingPage(),
                      ),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _heroPages.length,
                itemBuilder: (context, index) {
                  return _buildHeroPage(_heroPages[index]);
                },
              ),
            ),

            // Page Indicator & Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
              child: Column(
                children: [
                  // Page Indicator
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _heroPages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppColors.primaryOrange,
                      dotColor: AppColors.borderLight,
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 4,
                      spacing: 8,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Next/Get Started Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage == _heroPages.length - 1) {
                          // Last page - Navigate to landing
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LandingPage(),
                            ),
                          );
                        } else {
                          // Next page
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        _currentPage == _heroPages.length - 1
                            ? 'GET STARTED'
                            : 'NEXT',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroPage(HeroContent content) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration with gradient background
          Container(
            height: 300,
            width: 300,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: content.gradient,
              ),
              borderRadius: BorderRadius.circular(200),
            ),
            child: Center(
              child: Icon(
                _currentPage == 0 ? Icons.restaurant_menu : Icons.photo_camera,
                size: 120,
                color: Colors.white.withOpacity(0.9),
              ),
              // Replace with your actual image:
              // Image.asset(
              //   content.image,
              //   height: 280,
              //   fit: BoxFit.contain,
              // ),
            ),
          ),

          const SizedBox(height: 60),

          // Title
          Text(
            content.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.2,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 20),

          // Description
          Text(
            content.description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class HeroContent {
  final String title;
  final String description;
  final String image;
  final List<Color> gradient;

  HeroContent({
    required this.title,
    required this.description,
    required this.image,
    required this.gradient,
  });
}