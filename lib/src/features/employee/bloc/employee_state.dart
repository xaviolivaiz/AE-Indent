import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class EmployeeState{}

abstract class EmployeeActionState extends EmployeeState{}

class EmployeeInitialState extends EmployeeState{}

class PickedImageState extends EmployeeState{}

class EmployeeInitialFetchState extends EmployeeState{}

class EmployeeLoadingState extends EmployeeState{}

class EmployeeSuccessState extends EmployeeState{

  final EmployeeDataModel items;

  EmployeeSuccessState({required this.items});

}

class EmployeeErrorState extends EmployeeState{

  final String message;

  EmployeeErrorState({required this.message});

}

class SuccessNavigationState extends EmployeeActionState{}

class FailureToastState extends EmployeeActionState{

  final String message;

  FailureToastState({required this.message});

}

class RecentEmployeeFetchState extends EmployeeState{}

class DeleteEmployeeState extends EmployeeState{}

class DeleteEmployeeLoadingState extends EmployeeState{}

class DeleteEmployeeSuccessState extends EmployeeState{}

class DeleteEmployeeErrorState extends EmployeeState{}

class UpdateEmployeeLoadingState extends EmployeeActionState{}

class UpdateEmployeeSuccessState extends EmployeeActionState{}

class EditEnabledState extends EmployeeState{}

class EmptyValidationState extends EmployeeState{}

class EmployeeTypeChangedState extends EmployeeState{}

class CounterEmployeesInitialFetchState extends EmployeeState{}

class CounterEmployeesLoadingState extends EmployeeState{}

class CounterEmployeesSuccessState extends EmployeeState{

  final List<String> items;

  CounterEmployeesSuccessState({required this.items});

}

class CounterEmployeesErrorState extends EmployeeState{

  final String message;

  CounterEmployeesErrorState({required this.message});

}

class SelectedAssignedEmployeeState extends EmployeeState{}