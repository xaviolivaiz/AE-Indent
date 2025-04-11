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