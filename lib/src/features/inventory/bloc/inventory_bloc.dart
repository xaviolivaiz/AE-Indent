import 'dart:async';

import 'package:ae_indent/src/features/inventory/bloc/inventory_event.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_state.dart';
import 'package:bloc/bloc.dart';

class InventoryBloc extends Bloc<InventoryEvent,InventoryState>{

  InventoryBloc() : super(InventoryInitialState()){
    on<SelectedAdminDashboardIndexEvent>(_selectedAdminDashboardIndexEvent);
    on<SelectedEmployeeDashboardIndexEvent>(_selectedEmployeeDashboardIndexEvent);
    on<SelectedCounterAdminDashboardIndexEvent>(_selectedCounterAdminDashboardIndexEvent);
    on<SelectedCounterEmployeeDashboardIndexEvent>(_selectedCounterEmployeeDashboardIndexEvent);
    on<SelectedCounterSalesEmployeeDashboardIndexEvent>(_selectedCounterSalesEmployeeDashboardIndexEvent);
  }

  int _selectedAdminDashboardIndex = -1;
  int _selectedEmployeeDashboardIndex = -1;
  int _selectedCounterAdminDashboardIndex = -1;
  int _selectedCounterEmployeeDashboardIndex = -1;
  int _selectedCounterSalesEmployeeDashboardIndex = -1;

  int get selectedAdminDashboardIndex => _selectedAdminDashboardIndex;
  int get selectedEmployeeDashboardIndex => _selectedEmployeeDashboardIndex;
  int get selectedCounterAdminDashboardIndex => _selectedCounterAdminDashboardIndex;
  int get selectedCounterEmployeeDashboardIndex => _selectedCounterEmployeeDashboardIndex;
  int get selectedCounterSalesEmployeeDashboardIndex => _selectedCounterSalesEmployeeDashboardIndex;

  FutureOr<void> _selectedAdminDashboardIndexEvent(SelectedAdminDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedAdminDashboardIndex = event.index;

    emit(SelectedAdminDashboardIndexState());

  }

  FutureOr<void> _selectedEmployeeDashboardIndexEvent(SelectedEmployeeDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedEmployeeDashboardIndex = event.index;

    emit(SelectedEmployeeDashboardIndexState());

  }

  FutureOr<void> _selectedCounterAdminDashboardIndexEvent(SelectedCounterAdminDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedCounterAdminDashboardIndex = event.index;

    emit(SelectedCounterAdminDashboardIndexState());

  }

  FutureOr<void> _selectedCounterEmployeeDashboardIndexEvent(SelectedCounterEmployeeDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedCounterEmployeeDashboardIndex = event.index;

    emit(SelectedCounterEmployeeDashboardIndexState());

  }

  FutureOr<void> _selectedCounterSalesEmployeeDashboardIndexEvent(SelectedCounterSalesEmployeeDashboardIndexEvent event, Emitter<InventoryState> emit) async {

    _selectedCounterSalesEmployeeDashboardIndex = event.index;

    emit(SelectedCounterSalesEmployeeDashboardIndexState());

  }

}