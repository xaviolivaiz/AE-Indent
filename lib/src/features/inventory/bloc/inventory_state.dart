import 'package:meta/meta.dart';

@immutable
abstract class InventoryState{}

abstract class InventoryActionState extends InventoryState{}

class InventoryInitialState extends InventoryState{}

class SelectedAdminDashboardIndexState extends InventoryActionState{}

class SelectedEmployeeDashboardIndexState extends InventoryActionState{}