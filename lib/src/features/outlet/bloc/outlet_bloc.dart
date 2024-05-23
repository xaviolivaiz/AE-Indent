import 'dart:async';

import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/features/outlet/repos/outlet_repository.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:bloc/bloc.dart';

class OutletBloc extends Bloc<OutletEvent,OutletState>{

  // foodBloc = BlocProvider.of<FoodBloc>(context);
  // foodBloc.add(FoodFetched(mealId);

  OutletBloc() : super(OutletInitialState()){
    on<OutletInitialFetchEvent>(_outletInitialFetchEvent);
    on<AddOutletEvent>(_addOutletEvent);
  }

  FutureOr<void> _outletInitialFetchEvent(OutletInitialFetchEvent event, Emitter<OutletState> emit) async {

    emit(OutletLoadingState());

    final List<OutletDataModel> items = await OutletRepository.fetchOutlets();

    emit(OutletSuccessState(items: items));

  }

  FutureOr<void> _addOutletEvent(AddOutletEvent event, Emitter<OutletState> emit) async {

    emit(AddOutletLoadingState());

    final bool status = await OutletRepository.addOutlet(docId:event.docId, data: event.data);

    if(status){

      emit(AddOutletSuccessState());

    }else{

      emit(AddOutletErrorState());

    }

  }

}