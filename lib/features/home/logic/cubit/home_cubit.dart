import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skin_disease_detect/features/history/presentation/views/history_view.dart';
import 'package:skin_disease_detect/features/home/logic/cubit/home_states.dart';
import 'package:skin_disease_detect/features/skin_diseases/presentation/views/skin_view.dart';
import 'package:skin_disease_detect/features/chat/presentation/views/chat_screen.dart';
class HomeCubit extends Cubit<HomeStates>
{
  HomeCubit() : super(InitialHomeState());
  static HomeCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0;
  String userId = "current_user_id";
  void changeBottomNav(int index)
  {
    currentIndex = index;
    emit(ChangeBottomNavState());
  }
  List<Widget> get screens => [
    SkinView(userId: userId),
    HistoryScreen(userId: userId),
    const ChatScreen(),
  ];
}