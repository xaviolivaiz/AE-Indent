import 'dart:async';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/features/outlet/repository/outlet_repository.dart';
import 'package:ae_indent/src/models/api_models/create_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/delete_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlet_model;
import 'package:ae_indent/src/models/api_models/update_outlet_response_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:bloc/bloc.dart';

class OutletBloc extends Bloc<OutletEvent,OutletState>{

  final OutletRepository _outletRepository = OutletRepository();
  final AuthRepository _authRepository = AuthRepository();

  OutletBloc() : super(OutletInitialState()){
    on<OutletInitialFetchEvent>(_outletInitialFetchEvent);
    on<AddOutletEvent>(_addOutletEvent);
    on<DeleteOutletEvent>(_deleteOutletEvent);
    on<SearchOutletEvent>(_searchOutletEvent);
    on<UpdateOutletEvent>(_updateOutletEvent);
  }

  String _ownerId = '';

  FutureOr<void> _outletInitialFetchEvent(OutletInitialFetchEvent event, Emitter<OutletState> emit) async {

    emit(OutletLoadingState());

    try{

      await _authRepository.fetchSavedUser().then((UserDataModel value) async{

        if(event.isAdmin){

          _ownerId = value.empId.toString();

          final outlet_model.OutletsDataModel items = await _outletRepository.fetchOutlets(value.empId.toString());

          emit(OutletSuccessState(
              items: items
          ));

        }else{

          _ownerId = value.ownerId.toString();

          final outlet_model.OutletsDataModel items = await _outletRepository.fetchOutlets(value.ownerId.toString());

          emit(OutletSuccessState(
              items: items
          ));

        }

      }).onError((Object? err, StackTrace trace){

        emit(OutletErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(OutletErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _addOutletEvent(AddOutletEvent event, Emitter<OutletState> emit) async {

    emit(AddOutletLoadingState());

    final CreateOutletResponseModel response = await _outletRepository.createOutlet(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(AddOutletSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(AddOutletErrorState());
      emit(FailureToastState(
        message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _deleteOutletEvent(DeleteOutletEvent event, Emitter<OutletState> emit) async {

    emit(DeleteOutletLoadingState());

    final DeleteOutletResponseModel response = await _outletRepository.deleteOutlet(
        id: event.id
    );

    if(bool.parse(response.status.toString().toLowerCase()) == true){

      emit(DeleteOutletSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(DeleteOutletErrorState());
      emit(FailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _searchOutletEvent(SearchOutletEvent event, Emitter<OutletState> emit) async {

    emit(OutletLoadingState());

    try{

      final outlet_model.OutletsDataModel items = await _outletRepository.fetchOutlets(_ownerId).then((outlet_model.OutletsDataModel value){

        value.data!.retainWhere((outlet_model.Data data){

          final String name = data.name!.toString().toLowerCase();
          final bool nameMatches = name.contains(event.keyword.toLowerCase());

          if (nameMatches == true) {

            return true;

          }

          if (event.keyword.isEmpty) {

            return false;

          }

          return false;

        });

        return value;

      });

      emit(OutletSuccessState(
          items: items
      ));

    }catch(e){

      emit(OutletErrorState(
        message: e.toString()
      ));

    }

  }

  FutureOr<void> _updateOutletEvent(UpdateOutletEvent event, Emitter<OutletState> emit) async {

    emit(UpdateOutletLoadingState());

    final UpdateOutletResponseModel response = await _outletRepository.updateOutlet(event.data);

    if(bool.parse(response.status.toString()) == true){

      emit(UpdateOutletSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(UpdateOutletErrorState());
      emit(FailureToastState(
          message: response.message.toString()
      ));

    }

  }

}