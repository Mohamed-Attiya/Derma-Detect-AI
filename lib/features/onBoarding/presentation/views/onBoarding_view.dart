import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../auth/presentation/views/login_view.dart';
class OnboardingScreen extends StatefulWidget
{
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen>
{
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<OnboardingPage> _pages =
  [
    OnboardingPage(
      lottieAsset: 'assets/lottie/artificial intelligence.json',
      title: 'AI-Powered Diagnosis',
      description: 'Advanced artificial intelligence helps in accurate classification and detection of various skin diseases with high precision.',
    ),
    OnboardingPage(
      lottieAsset: 'assets/lottie/Dermatologist.json',
      title: 'Skin Diseases Awareness',
      description: 'Early detection of skin diseases is crucial for effective treatment. Our app helps you identify potential issues quickly.',
    ),
    OnboardingPage(
      lottieAsset: 'assets/lottie/doctors.json',
      title: 'Medical Chat Assistant',
      description: 'Get instant information about skin conditions through our intelligent chat bot, providing reliable medical insights.',
    ),
  ];
  @override
  Widget build(BuildContext context)
  {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 350;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            if (_currentPage < _pages.length - 1)
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: isSmallScreen ? 10 : 20,
                    right: isSmallScreen ? 15 : 24,
                  ),
                  child: TextButton(
                    onPressed: ()
                    {
                      _goToLogin();
                    },
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14 : 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (int page)
                {
                  setState(()
                  {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index)
                {
                  return _buildOnboardingPage(_pages[index], size, isSmallScreen);
                },
              ),
            ),
            // Bottom Section
            _buildBottomSection(size, isSmallScreen),
          ],
        ),
      ),
    );
  }
  Widget _buildOnboardingPage(OnboardingPage page, Size size, bool isSmallScreen)
  {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 20 : 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isSmallScreen ? size.width * 0.7 : size.width * 0.8,
              height: isSmallScreen ? size.width * 0.7 : size.width * 0.8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[50],
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Lottie.asset(
                page.lottieAsset,
                fit: BoxFit.contain,
                repeat: true,
              ),
            ),
            SizedBox(height: isSmallScreen ? 30 : 50),
            Text(
              page.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isSmallScreen ? 22 : 28,
                fontWeight: FontWeight.bold,
                color: Colors.grey[900],
                height: 1.3,
              ),
            ),
            SizedBox(height: isSmallScreen ? 15 : 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 10 : 20),
              child: Text(
                page.description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSmallScreen ? 14 : 16,
                  color: Colors.grey[600],
                  height: 1.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildBottomSection(Size size, bool isSmallScreen)
  {
    return Padding(
      padding: EdgeInsets.only(
        bottom: isSmallScreen ? 20 : 40,
        left: isSmallScreen ? 20 : 32,
        right: isSmallScreen ? 20 : 32,
        top: isSmallScreen ? 20 : 30,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_pages.length, (index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: isSmallScreen ? 3 : 4),
                width: isSmallScreen ? 8 : 12,
                height: isSmallScreen ? 8 : 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? const Color(0xFF2E7D32)
                      : Colors.grey[300],
                ),
              );
            }),
          ),
          SizedBox(height: isSmallScreen ? 25 : 35),
          Container(
            width: double.infinity,
            height: isSmallScreen ? 50 : 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF2E7D32), Color(0xFF1976D2)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1976D2).withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
                onTap: () {
                  if (_currentPage == _pages.length - 1) {
                    _goToLogin();
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Center(
                  child: Text(
                    _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  void _goToLogin()
  {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginView()),
    );
  }
}
class OnboardingPage
{
  final String lottieAsset;
  final String title;
  final String description;
  OnboardingPage({
    required this.lottieAsset,
    required this.title,
    required this.description,
  });
}