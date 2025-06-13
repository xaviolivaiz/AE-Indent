import 'package:meta/meta.dart';

@immutable
abstract class EmployeeEvent{}

class PickImageEvent extends EmployeeEvent{

  final String image;

  PickImageEvent({required this.image});

}

class EmployeeFetchEvent extends EmployeeEvent{}

class SearchEmployeeEvent extends EmployeeEvent{

  final String keyword;

  SearchEmployeeEvent({required this.keyword});

}

class RecentEmployeeFetchEvent extends EmployeeEvent{}

class DeleteEmployeeEvent extends EmployeeEvent{

  final String id;

  DeleteEmployeeEvent({required this.id});

}

class UpdateEmployeeEvent extends EmployeeEvent{

  final Map<String,dynamic> data;

  UpdateEmployeeEvent({required this.data});

}

class EditEnableClickedEvent extends EmployeeEvent{

  final bool isEnabled;

  EditEnableClickedEvent({required this.isEnabled});

}

class EmptyValidationClickedEvent extends EmployeeEvent{

  final bool isEnabled;

  EmptyValidationClickedEvent({required this.isEnabled});

}

class EmployeeTypeChangeEvent extends EmployeeEvent{

  final bool isShift;

  EmployeeTypeChangeEvent({required this.isShift});

}

class CounterEmployeesFetchEvent extends EmployeeEvent{}

class SelectedAssignedEmployeeEvent extends EmployeeEvent{

  final String assignedEmployee;

  SelectedAssignedEmployeeEvent({required this.assignedEmployee});

}

class CounterSalesEmployeesFetchEvent extends EmployeeEvent{}