import 'package:meta/meta.dart';

@immutable
abstract class InventoryEvent{}

class SelectedAdminDashboardIndexEvent extends InventoryEvent{

  final int index;

  SelectedAdminDashboardIndexEvent({required this.index});

}

class SelectedEmployeeDashboardIndexEvent extends InventoryEvent{

  final int index;

  SelectedEmployeeDashboardIndexEvent({required this.index});

}

class SelectedCounterAdminDashboardIndexEvent extends InventoryEvent{

  final int index;

  SelectedCounterAdminDashboardIndexEvent({required this.index});

}

class SelectedCounterEmployeeDashboardIndexEvent extends InventoryEvent{

  final int index;

  SelectedCounterEmployeeDashboardIndexEvent({required this.index});

}

class SelectedCounterSalesEmployeeDashboardIndexEvent extends InventoryEvent{

  final int index;

  SelectedCounterSalesEmployeeDashboardIndexEvent({required this.index});

}