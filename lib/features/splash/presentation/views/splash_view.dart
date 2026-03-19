import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:skin_disease_detect/features/auth/logic/cubit/auth_cubit.dart';
import 'package:skin_disease_detect/features/auth/logic/cubit/auth_states.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
    
    // Navigate after delay or state change
    Future.delayed(const Duration(seconds: 3), () {
      _checkAuthAndNavigate();
    });
  }
  
  void _checkAuthAndNavigate() {
    if (!mounted) return;
    
    final authCubit = context.read<AuthCubit>();
    if (authCubit.currentUser != null) {
       // If user is already loaded (from main.dart call)
       context.go('/home');
    } else {
       // Check if we are still loading or if no user
       // For simplicity, if no user object yet, go to onboarding/login
       // Ideally we should wait for 'getCurrentUser' to finish. 
       // But 'getCurrentUser' is called in main.dart, so we can listen to state or check local storage.
       // Since FirebaseAuth persistence is enabled, we could also check FirebaseAuth.instance.currentUser directly here as a fallback
       // But we want to use Cubit. 
       
       context.go('/onboarding');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 350;
    
    return BlocListener<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is SuccessGetUserState || state is SuccessLoginState) {
           context.go('/home');
        } else if (state is ErrorGetUserState) {
           context.go('/onboarding');
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _animation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: isSmallScreen ? size.width * 0.5 : size.width * 0.6,
                    height: isSmallScreen ? size.width * 0.5 : size.width * 0.6,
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
                      'assets/lottie/Dermatology.json',
                      fit: BoxFit.contain,
                      repeat: true,
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 20 : 40),
                  Text(
                    'DermaDetect AI',
                    style: TextStyle(
                      fontSize: isSmallScreen ? 28 : 32,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2E7D32),
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 8 : 12),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 20 : 40),
                    child: Text(
                      'AI-Powered Skin Disease Detection',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isSmallScreen ? 14 : 16,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 30 : 50),
                  SizedBox(
                    width: isSmallScreen ? 24 : 30,
                    height: isSmallScreen ? 24 : 30,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        const Color(0xFF2E7D32).withOpacity(0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
