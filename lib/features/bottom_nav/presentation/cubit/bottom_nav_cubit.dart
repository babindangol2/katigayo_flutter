// bottom_nav_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'bottom_nav_state.dart';

class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit() : super(const BottomNavState());

  void changeTab(int index) {
    if (index == state.selectedIndex) return;
    emit(BottomNavState(selectedIndex: index));
  }
}
