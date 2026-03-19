import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skin_disease_detect/features/home/logic/cubit/home_cubit.dart';
import 'package:skin_disease_detect/features/home/logic/cubit/home_states.dart';
class HomeLayout extends StatelessWidget
{
  final String userId;
  const HomeLayout({super.key, required this.userId});
  @override
  Widget build(BuildContext context)
  {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state)
      {
        final homeCubit = HomeCubit.get(context);
        return Scaffold(
          body: homeCubit.screens[homeCubit.currentIndex],
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              currentIndex: homeCubit.currentIndex,
              onTap: (index) => homeCubit.changeBottomNav(index),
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
          ),
        );
      },
    );
  }
}