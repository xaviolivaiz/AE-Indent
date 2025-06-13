import 'dart:async';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/features/employee/repository/employee_repository.dart';
import 'package:ae_indent/src/models/api_models/counter_employees_model.dart' as counter_employees;
import 'package:ae_indent/src/models/api_models/delete_employee_response_model.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/models/api_models/updated_employee_response_model.dart' as updated_data;
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';

class EmployeeBloc extends Bloc<EmployeeEvent,EmployeeState>{

  final EmployeeRepository _employeeRepository = EmployeeRepository();
  final AuthRepository _authRepository = AuthRepository();

  EmployeeBloc() : super(EmployeeInitialState()){
    on<PickImageEvent>(_pickImageEvent);
    on<EmployeeFetchEvent>(_employeeFetchEvent);
    on<SearchEmployeeEvent>(_searchEmployeeEvent);
    on<RecentEmployeeFetchEvent>(_recentEmployeeFetchEvent);
    on<DeleteEmployeeEvent>(_deleteProductEvent);
    on<UpdateEmployeeEvent>(_updateEmployeeEvent);
    on<EditEnableClickedEvent>(_editEnableClickedEvent);
    on<EmptyValidationClickedEvent>(_emptyValidationClickedEvent);
    on<EmployeeTypeChangeEvent>(_employeeTypeChangeEvent);
    on<CounterEmployeesFetchEvent>(_counterEmployeesFetchEvent);
    on<SelectedAssignedEmployeeEvent>(_pickedAssignedEmployeeEvent);
    on<CounterSalesEmployeesFetchEvent>(_counterSalesEmployeesFetchEvent);
  }

  String _selectedImage = '';
  bool _isEditEnabled = false;
  bool _isEmptyValidation = false;
  String _ownerId = '';
  bool _isShift = true;
  String? _assignedEmployee;

  String get selectedImage => _selectedImage;
  bool get isEditEnabled => _isEditEnabled;
  bool get isEmptyValidation => _isEmptyValidation;
  bool get isShift => _isShift;
  String? get assignedEmployee => _assignedEmployee;

  FutureOr<void> _pickImageEvent(PickImageEvent event, Emitter<EmployeeState> emit) async {

    _selectedImage = event.image;

    emit(PickedImageState());

  }

  FutureOr<void> _employeeTypeChangeEvent(EmployeeTypeChangeEvent event, Emitter<EmployeeState> emit) async {

    _isShift = event.isShift;

    emit(EmployeeTypeChangedState());

  }

  FutureOr<void> _employeeFetchEvent(EmployeeFetchEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        _ownerId = value.empId.toString();

        final EmployeeDataModel items = await _employeeRepository.fetchEmployees(value.empId.toString());

        emit(EmployeeSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(EmployeeErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(EmployeeErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchEmployeeEvent(SearchEmployeeEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    await _employeeRepository.fetchEmployees(_ownerId).then((EmployeeDataModel value){

      value.data!.retainWhere((Data items){

        final String name = items.name!.toLowerCase();
        final String email = items.email!.toLowerCase();
        final bool nameMatches = name.contains(event.keyword.toLowerCase()) || email.contains(event.keyword.toLowerCase());

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      emit(EmployeeSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(EmployeeErrorState(
          message: error.toString()
      ));

      emit(FailureToastState(
          message: error.toString()
      ));

    });

  }

  FutureOr<void> _recentEmployeeFetchEvent(RecentEmployeeFetchEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        _ownerId = value.empId.toString();

        final EmployeeDataModel items = await _employeeRepository.fetchRecentEmployees(value.empId.toString());

        emit(EmployeeSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(EmployeeErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(EmployeeErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _deleteProductEvent(DeleteEmployeeEvent event, Emitter<EmployeeState> emit) async {

    emit(DeleteEmployeeLoadingState());

    final DeleteEmployeeResponseModel response = await _employeeRepository.deleteEmployee(
        id: event.id
    );

    if(bool.parse(response.status.toString().toLowerCase()) == true){

      emit(DeleteEmployeeSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(DeleteEmployeeErrorState());

    }

  }

  FutureOr<void> _updateEmployeeEvent(UpdateEmployeeEvent event, Emitter<EmployeeState> emit) async {

    emit(UpdateEmployeeLoadingState());

    final updated_data.UpdatedEmployeeResponseModel response = await _employeeRepository.updateEmployee(
      id: event.data['id'],
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(UpdateEmployeeSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(FailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _editEnableClickedEvent(EditEnableClickedEvent event, Emitter<EmployeeState> emit) async {

    _isEditEnabled = event.isEnabled;

    emit(EditEnabledState());

  }

  FutureOr<void> _emptyValidationClickedEvent(EmptyValidationClickedEvent event, Emitter<EmployeeState> emit) async {

    _isEmptyValidation = event.isEnabled;

    emit(EditEnabledState());

  }

  FutureOr<void> _counterEmployeesFetchEvent(CounterEmployeesFetchEvent event, Emitter<EmployeeState> emit) async {

    emit(CounterEmployeesLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        _ownerId = value.empId.toString();

        final counter_employees.CounterEmployeesModel items = await _employeeRepository.fetchCounterEmployees(value.empId.toString());

        final List<String> emails = items.data!.map((counter_employees.Data item) => item.email.toString()).toList();

        emit(CounterEmployeesSuccessState(
            items: emails
        ));

      }).onError((Object? err, StackTrace trace){

        emit(CounterEmployeesErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(CounterEmployeesErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _pickedAssignedEmployeeEvent(SelectedAssignedEmployeeEvent event, Emitter<EmployeeState> emit) async {

    _assignedEmployee = event.assignedEmployee;

    emit(SelectedAssignedEmployeeState());

  }

  FutureOr<void> _counterSalesEmployeesFetchEvent(CounterSalesEmployeesFetchEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        final EmployeeDataModel items = await _employeeRepository.fetchCounterSalesEmployees(value.email.toString());

        emit(EmployeeSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(EmployeeErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(EmployeeErrorState(
          message: e.toString()
      ));

    }

  }

}