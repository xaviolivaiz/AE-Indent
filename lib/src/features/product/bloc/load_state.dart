import 'package:ae_indent/src/models/api_models/load_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class LoadState{}

abstract class LoadActionState extends LoadState{}

class LoadInitialState extends LoadState{}

class AddLoadDateSelectedState extends LoadState{}

class AddLoadSelectedFormatState extends LoadState{}

class AddLoadSelectedCategoryState extends LoadState{}

class AddLoadSelectedProductState extends LoadState{}

class AddLoadProductLoadingState extends LoadState{}

class AddLoadProductSuccessState extends LoadState{}

class AddLoadProductErrorState extends LoadState{}

class LoadSuccessNavigationState extends LoadState{}

class LoadFailureToastState extends LoadState{

  final String message;

  LoadFailureToastState({required this.message});

}

class LoadProductsFetchState extends LoadState{}

class LoadProductsLoadingState extends LoadState{}

class LoadProductsSuccessState extends LoadState{

  final LoadProductsDataModel items;

  LoadProductsSuccessState({required this.items});

}

class LoadProductErrorState extends LoadState{

  final String message;

  LoadProductErrorState({required this.message});

}

class DeleteLoadProductState extends LoadState{}

class DeleteLoadProductLoadingState extends LoadState{}

class DeleteLoadProductSuccessState extends LoadState{}

class DeleteLoadProductErrorState extends LoadState{}

class LoadProductQuantityChangedState extends LoadState{}

class StocksFetchState extends LoadState{}

class StocksLoadingState extends LoadState{}

class StocksSuccessState extends LoadState{

  final StocksDataModel items;

  StocksSuccessState({required this.items});

}

class StocksErrorState extends LoadState{

  final String message;

  StocksErrorState({required this.message});

}

class AddStockLoadingState extends LoadState{}

class AddStockSuccessState extends LoadState{}

class AddStockErrorState extends LoadState{}

class CounterSalesLoadSuccessNavigationState extends LoadState{}