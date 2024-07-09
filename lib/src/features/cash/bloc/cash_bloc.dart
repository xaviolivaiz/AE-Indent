import 'dart:async';

import 'package:ae_indent/src/features/cash/bloc/cash_event.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_state.dart';
import 'package:ae_indent/src/features/cash/repos/cash_repository.dart';
import 'package:ae_indent/src/models/cash_data_model.dart';
import 'package:bloc/bloc.dart';

class CashBloc extends Bloc<CashEvent,CashState>{

  Set<String> outLets = <String>{};
  int totalPrice = 0;
  int unPaidTotal = 0;

  CashBloc() : super(CashInitialState()){
    on<CashInitialFetchEvent>(_cashInitialFetchEvent);
    on<SearchOutletCashEvent>(_searchedOutletCash);
    on<FilterOutletCashEvent>(_filterOutlets);
    on<DeleteOutletCashEvent>(_deleteOutletCash);
  }

  FutureOr<void> _cashInitialFetchEvent(CashInitialFetchEvent event, Emitter<CashState> emit) async {

    emit(CashLoadingState());

    final List<CashDataModel> items = await CashRepository.fetchCashData();

    for(int i=0; i<items.length; i++){

      outLets.add(items[i].outletName.toString());
      totalPrice += int.parse(items[i].totalPrice.toString());
      unPaidTotal += int.parse(items[i].outstandingBalance.toString());

    }

    emit(CashSuccessState(items: items));

  }

  FutureOr<void> _searchedOutletCash(SearchOutletCashEvent event, Emitter<CashState> emit) async {

    await CashRepository.fetchCashData().then((List<CashDataModel> value){

      value.retainWhere((CashDataModel data){

        final String name = data.outletName.toString();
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

      emit(CashSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(CashErrorState(
          message: error.toString()
      ));

    });

  }

  FutureOr<void> _filterOutlets(FilterOutletCashEvent event, Emitter<CashState> emit) async {

    await CashRepository.fetchCashData().then((List<CashDataModel> value){

      value.retainWhere((CashDataModel data){

        final DateTime outletDate = DateTime.parse(data.date.toString());

        if (outletDate.isAfter(event.startDate) == outletDate.isBefore(event.endDate)) {

          return true;

        }

        return false;

      });

      emit(CashSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(CashErrorState(
          message: error.toString()
      ));

    });

  }

  FutureOr<void> _deleteOutletCash(DeleteOutletCashEvent event, Emitter<CashState> emit) async{

    emit(DeletingOutletCashState());

    await CashRepository.deleteOutlet(id: event.id).then((bool value){

      emit(DeletedOutletCashState());

    }).onError((Object? error, StackTrace stackTrace){

      emit(DeletedOutletCashState());

    });

  }

}