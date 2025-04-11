import 'dart:async';

import 'package:ae_indent/src/features/inventory/bloc/inventory_event.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_state.dart';
import 'package:bloc/bloc.dart';

class InventoryBloc extends Bloc<InventoryEvent,InventoryState>{

  InventoryBloc() : super(InventoryInitialState()){
    on<SelectedAdminDashboardIndexEvent>(_selectedAdminDashboardIndexEvent);
    on<SelectedEmployeeDashboardIndexEvent>(_selectedEmployeeDashboardIndexEvent);
  }

  int _selectedAdminDashboardIndex = -1;
  int _selectedEmployeeDashboardIndex = -1;

  int get selectedAdminDashboardIndex => _selectedAdminDashboardIndex;
  int get selectedEmployeeDashboardIndex => _selectedEmployeeDashboardIndex;

  FutureOr<void> _selectedAdminDashboardIndexEvent(SelectedAdminDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedAdminDashboardIndex = event.index;

    emit(SelectedAdminDashboardIndexState());

  }

  FutureOr<void> _selectedEmployeeDashboardIndexEvent(SelectedEmployeeDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedEmployeeDashboardIndex = event.index;

    emit(SelectedEmployeeDashboardIndexState());

  }

}