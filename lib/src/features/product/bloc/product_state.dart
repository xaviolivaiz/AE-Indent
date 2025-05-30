import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class ProductState{}

abstract class ProductActionState extends ProductState{}

class ProductInitialState extends ProductState{}

class ProductFetchState extends ProductState{}

class ProductLoadingState extends ProductState{}

class ProductSuccessState extends ProductState{

  final ProductsDataModel items;

  ProductSuccessState({required this.items});

}

class ProductErrorState extends ProductState{

  final String message;

  ProductErrorState({required this.message});

}

class AddProductLoadingState extends ProductState{}

class AddProductSuccessState extends ProductState{}

class AddProductErrorState extends ProductState{}

class DeleteProductState extends ProductState{}

class DeleteProductLoadingState extends ProductState{}

class DeleteProductSuccessState extends ProductState{}

class DeleteProductErrorState extends ProductState{}

class SuccessNavigationState extends ProductActionState{}

class FailureToastState extends ProductActionState{

  final String message;

  FailureToastState({required this.message});

}

class PickedImageState extends ProductState{}

class SwitchedState extends ProductState{}

class ChangedQuantityState extends ProductState{}

class UpdateProductLoadingState extends ProductState{}

class UpdateProductSuccessState extends ProductState{}

class UpdateProductErrorState extends ProductState{}

class EmployeeStocksFetchState extends ProductState{}

class EmployeeStocksLoadingState extends ProductState{}

class EmployeeStocksSuccessState extends ProductState{

  final StocksDataModel items;

  EmployeeStocksSuccessState({required this.items});

}

class EmployeeStocksErrorState extends ProductState{

  final String message;

  EmployeeStocksErrorState({required this.message});

}