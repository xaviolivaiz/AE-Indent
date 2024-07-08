import 'package:ae_indent/src/models/cash_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class CashState{}

class CashInitialState extends CashState{}

class CashInitialFetchState extends CashState{}

class CashLoadingState extends CashState{}

class CashSuccessState extends CashState{

  final List<CashDataModel> items;

  CashSuccessState({required this.items});

}

class CashErrorState extends CashState{

  final String message;

  CashErrorState({required this.message});

}

class SearchedOutletCashState extends CashState{}

class FilterOutletCashState extends CashState{}

class DeletingOutletCashState extends CashState{}

class DeletedOutletCashState extends CashState{}

class ErrorDeletingCashState extends CashState{}