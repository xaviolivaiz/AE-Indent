import 'dart:async';

import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/features/outlet/repository/outlet_repository.dart';
import 'package:ae_indent/src/models/api_models/create_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/delete_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:bloc/bloc.dart';

class OutletBloc extends Bloc<OutletEvent,OutletState>{

  final OutletRepository _outletRepository = OutletRepository();

  OutletBloc() : super(OutletInitialState()){
    on<OutletInitialFetchEvent>(_outletInitialFetchEvent);
    on<AddOutletEvent>(_addOutletEvent);
    on<DeleteOutletEvent>(_deleteOutletEvent);
  }

  FutureOr<void> _outletInitialFetchEvent(OutletInitialFetchEvent event, Emitter<OutletState> emit) async {

    emit(OutletLoadingState());

    final OutletsDataModel items = await _outletRepository.fetchOutlets();

    emit(OutletSuccessState(items: items));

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

}