import 'dart:async';

import 'package:ae_indent/src/features/cash/bloc/cash_event.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_state.dart';
import 'package:ae_indent/src/features/cash/repos/cash_repository.dart';
import 'package:ae_indent/src/models/cash_data_model.dart';
import 'package:bloc/bloc.dart';

class CashBloc extends Bloc<CashEvent,CashState>{

  CashBloc() : super(CashInitialState()){
    on<CashInitialFetchEvent>(_cashInitialFetchEvent);
    on<SearchOutletCashEvent>(_searchedOutletCash);
  }

  FutureOr<void> _cashInitialFetchEvent(CashInitialFetchEvent event, Emitter<CashState> emit) async {

    emit(CashLoadingState());

    final List<CashDataModel> items = await CashRepository.fetchCashData();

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

}