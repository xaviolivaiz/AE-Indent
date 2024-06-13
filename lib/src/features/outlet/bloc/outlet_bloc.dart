import 'dart:async';

import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/features/outlet/repos/outlet_repository.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:bloc/bloc.dart';

class OutletBloc extends Bloc<OutletEvent,OutletState>{

  String storeName = '';

  OutletBloc() : super(OutletInitialState()){
    on<OutletInitialFetchEvent>(_outletInitialFetchEvent);
    on<AddOutletEvent>(_addOutletEvent);
    on<SearchOutletEvent>(_searchedOutlet);
    on<OutletProductsInitialFetchEvent>(_outletProductsInitialFetchEvent);
    on<OutletStorePickedEvent>(_onStoreSelected);
    on<AddOutletProductEvent>(_addOutletProductEvent);
  }

  FutureOr<void> _outletInitialFetchEvent(OutletInitialFetchEvent event, Emitter<OutletState> emit) async {

    emit(OutletLoadingState());

    final List<OutletDataModel> items = await OutletRepository.fetchOutlets();

    emit(OutletSuccessState(items: items));

  }

  FutureOr<void> _searchedOutlet(SearchOutletEvent event, Emitter<OutletState> emit) async {

    await OutletRepository.fetchOutlets().then((List<OutletDataModel> value){

      value.retainWhere((OutletDataModel data){

        final String name = data.name.toString();
        final String location = data.location.toString();

        final bool nameMatches = name.contains(event.text);
        final bool locationMatches = location.contains(event.text);

        if (nameMatches == true || locationMatches == true) {

          return true;

        }

        if (event.text.isEmpty) {

          return false;

        }

        return false;

      });

      emit(OutletSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(OutletErrorState(
        message: error.toString()
      ));

    });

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

  FutureOr<void> _outletProductsInitialFetchEvent(OutletProductsInitialFetchEvent event, Emitter<OutletState> emit) async {

    emit(OutletProductLoadingState());

    final List<OutletProductsDataModel> items = await OutletRepository.fetchOutletProducts(
        outletId: event.outletId
    );

    emit(OutletProductSuccessState(items: items));

  }

  FutureOr<void> _onStoreSelected(OutletStorePickedEvent event, Emitter<OutletState> emit) async{

    storeName = event.storeName;
    emit(OutletStorePickedState(
        storeName: storeName
    ));

  }

  FutureOr<void> _addOutletProductEvent(AddOutletProductEvent event, Emitter<OutletState> emit) async {

    emit(AddOutletProductLoadingState());

    final bool status = await OutletRepository.addOutletProduct(outletName: event.shopName, data: event.data);

    if(status){

      emit(AddOutletProductSuccessState());

    }else{

      emit(AddOutletErrorState());

    }

  }

}