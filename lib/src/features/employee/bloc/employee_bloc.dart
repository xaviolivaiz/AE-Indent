import 'dart:async';

import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/features/employee/repository/employee_repository.dart';
import 'package:ae_indent/src/models/api_models/delete_employee_response_model.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/models/api_models/updated_employee_response_model.dart' as updated_data;
import 'package:bloc/bloc.dart';

class EmployeeBloc extends Bloc<EmployeeEvent,EmployeeState>{

  final EmployeeRepository _employeeRepository = EmployeeRepository();

  EmployeeBloc() : super(EmployeeInitialState()){
    on<PickImageEvent>(_pickImageEvent);
    on<EmployeeFetchEvent>(_employeeFetchEvent);
    on<SearchEmployeeEvent>(_searchEmployeeEvent);
    on<RecentEmployeeFetchEvent>(_recentEmployeeFetchEvent);
    on<DeleteEmployeeEvent>(_deleteProductEvent);
    on<UpdateEmployeeEvent>(_updateEmployeeEvent);
    on<EditEnableClickedEvent>(_editEnableClickedEvent);
    on<EmptyValidationClickedEvent>(_emptyValidationClickedEvent);
  }

  String _selectedImage = '';
  bool _isEditEnabled = false;
  bool _isEmptyValidation = false;

  String get selectedImage => _selectedImage;
  bool get isEditEnabled => _isEditEnabled;
  bool get isEmptyValidation => _isEmptyValidation;

  FutureOr<void> _pickImageEvent(PickImageEvent event, Emitter<EmployeeState> emit) async {

    _selectedImage = event.image;

    emit(PickedImageState());

  }

  FutureOr<void> _employeeFetchEvent(EmployeeFetchEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    try{

      final EmployeeDataModel items = await _employeeRepository.fetchEmployees();

      emit(EmployeeSuccessState(
          items: items
      ));

    }catch(e){

      emit(EmployeeErrorState(
          message: e.toString()
      ));

      emit(FailureToastState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchEmployeeEvent(SearchEmployeeEvent event, Emitter<EmployeeState> emit) async {

    emit(EmployeeLoadingState());

    await _employeeRepository.fetchEmployees().then((EmployeeDataModel value){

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

      final EmployeeDataModel items = await _employeeRepository.fetchRecentEmployees();

      emit(EmployeeSuccessState(
          items: items
      ));

    }catch(e){

      emit(EmployeeErrorState(
          message: e.toString()
      ));

      emit(FailureToastState(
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

}