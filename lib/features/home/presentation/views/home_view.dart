import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skin_disease_detect/core/di/injection.dart';
import 'package:skin_disease_detect/features/auth/logic/cubit/auth_cubit.dart';
import 'package:skin_disease_detect/features/chat/presentation/views/chat_screen.dart';
import 'package:skin_disease_detect/features/history/presentation/views/history_view.dart';
import 'package:skin_disease_detect/features/home/presentation/cubit/home_cubit.dart';
import 'package:skin_disease_detect/features/home/presentation/cubit/home_state.dart';
import 'package:skin_disease_detect/features/skin_diseases/presentation/views/skin_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final homeCubit = context.read<HomeCubit>();
          final authCubit = context.read<AuthCubit>(); // Provided globally or via parent
          final userId = authCubit.currentUser?.id ?? '';
          
          final List<Widget> screens = [
            SkinView(userId: userId),
            HistoryScreen(userId: userId),
            const ChatScreen(),
          ];

          return Scaffold(
            body: IndexedStack(
                index: homeCubit.currentIndex,
                children: screens,
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: homeCubit.currentIndex,
              onTap: (index) => homeCubit.changeTab(index),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.grey,
              elevation: 0,
              backgroundColor: Colors.white,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.health_and_safety_outlined),
                  activeIcon: Icon(Icons.health_and_safety),
                  label: 'Scan',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.history_outlined),
                  activeIcon: Icon(Icons.history),
                  label: 'History',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.chat_outlined),
                  activeIcon: Icon(Icons.chat),
                  label: 'Chat',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
